import shutil
import math
from io import BytesIO
from pathlib import Path
from uuid import uuid4
from fastapi import HTTPException, UploadFile
from openpyxl import Workbook
from sqlalchemy.orm import Session

from app.core.config import settings
from app.repositories.carga_repository import (
    obtener_carga_por_nombre_archivo,
    obtener_errores_por_carga,
    obtener_todos_los_errores_por_carga,
)
from app.schemas.cargas_masivas_schema import EstadoCargaResponse, ErrorCargaItem

EXTENSION_PERMITIDA = ".xlsx"
ESTADO_RECIBIDO = "RECIBIDO"
ESTADO_PENDIENTE = "PENDIENTE"
TAMANO_PAGINA_DEFECTO = 20


def _validar_storage_in() -> None:
    print(f"[UPLOAD] Validando carpeta: {settings.STORAGE_IN}", flush=True)
    if not settings.STORAGE_IN.exists():
        raise HTTPException(
            status_code=500,
            detail="La carpeta de entrada /storage/in no existe.",
        )
    if not settings.STORAGE_IN.is_dir():
        raise HTTPException(
            status_code=500,
            detail="La ruta /storage/in no es una carpeta válida.",
        )


def _validar_archivo_excel(archivo: UploadFile) -> str:
    if not archivo.filename:
        raise HTTPException(
            status_code=400,
            detail="No se recibió ningún archivo.",
        )
    nombre_original = Path(archivo.filename).name
    extension = Path(nombre_original).suffix.lower()
    print(f"[UPLOAD] Archivo recibido: {nombre_original}", flush=True)
    print(f"[UPLOAD] Extensión detectada: {extension}", flush=True)
    if extension != EXTENSION_PERMITIDA:
        raise HTTPException(
            status_code=400,
            detail="Formato no permitido. Solo se permiten archivos .xlsx.",
        )
    return nombre_original


def recibir_archivo_carga_masiva(archivo: UploadFile) -> dict:
    print("[UPLOAD] Iniciando carga masiva...", flush=True)
    _validar_storage_in()
    nombre_original = _validar_archivo_excel(archivo)
    nombre_sistema = f"{uuid4()}{EXTENSION_PERMITIDA}"
    ruta_destino = settings.STORAGE_IN / nombre_sistema
    print(f"[UPLOAD] Nombre sistema: {nombre_sistema}", flush=True)
    print(f"[UPLOAD] Ruta destino: {ruta_destino}", flush=True)
    try:
        with ruta_destino.open("wb") as buffer:
            shutil.copyfileobj(archivo.file, buffer)
        existe = ruta_destino.exists()
        tamanio = ruta_destino.stat().st_size if existe else 0
        print(f"[UPLOAD] Archivo creado: {existe}", flush=True)
        print(f"[UPLOAD] Tamaño archivo: {tamanio} bytes", flush=True)
        return {
            "nombre_archivo_original": nombre_original,
            "nombre_archivo_sistema": nombre_sistema,
            "estado": ESTADO_RECIBIDO,
            "mensaje": "Archivo recibido correctamente y almacenado para procesamiento ETL.",
        }
    except Exception as exc:
        print(f"[UPLOAD] ERROR guardando archivo: {exc}", flush=True)
        if ruta_destino.exists():
            ruta_destino.unlink()
        raise HTTPException(
            status_code=500,
            detail=f"Error guardando el archivo de carga masiva: {str(exc)}",
        )
    finally:
        archivo.file.close()


def consultar_estado_carga_masiva(
    db: Session,
    nombre_archivo_sistema: str,
    pagina: int = 1,
    tamano_pagina: int = TAMANO_PAGINA_DEFECTO,
) -> EstadoCargaResponse:
    carga = obtener_carga_por_nombre_archivo(db, nombre_archivo_sistema)

    if carga is None:
        return EstadoCargaResponse(
            total=0,
            correctos=0,
            errores=0,
            estado=ESTADO_PENDIENTE,
            detalle_errores=[],
            pagina=1,
            tamano_pagina=tamano_pagina,
            total_paginas=0,
        )

    offset = (pagina - 1) * tamano_pagina
    errores = obtener_errores_por_carga(db, carga.id, offset=offset, limite=tamano_pagina)
    total_paginas = math.ceil(carga.filas_error / tamano_pagina) if carga.filas_error else 0

    return EstadoCargaResponse(
        total=carga.total_filas,
        correctos=carga.filas_validas,
        errores=carga.filas_error,
        estado=carga.estado,
        detalle_errores=[
            ErrorCargaItem(
                fila=e.fila,
                columna=e.columna,
                valor=e.valor_recibido,
                mensaje=e.mensaje,
            )
            for e in errores
        ],
        pagina=pagina,
        tamano_pagina=tamano_pagina,
        total_paginas=total_paginas,
    )


def generar_resumen_excel(db: Session, nombre_archivo_sistema: str) -> BytesIO:
    carga = obtener_carga_por_nombre_archivo(db, nombre_archivo_sistema)

    if carga is None:
        raise HTTPException(
            status_code=404,
            detail="No se encontró la carga solicitada. Puede que todavía no haya sido procesada.",
        )

    # write_only=True: modo eficiente en memoria, necesario si hay
    # miles de filas de error (archivos grandes tipo 300.000 filas).
    wb = Workbook(write_only=True)

    hoja_resumen = wb.create_sheet("Resumen")
    hoja_resumen.append(["Archivo", carga.nombre_archivo])
    hoja_resumen.append(["Fecha de carga", carga.fecha.strftime("%Y-%m-%d %H:%M:%S") if carga.fecha else ""])
    hoja_resumen.append(["Estado", carga.estado])
    hoja_resumen.append(["Total de registros", carga.total_filas])
    hoja_resumen.append(["Registros cargados correctamente", carga.filas_validas])
    hoja_resumen.append(["Registros con error", carga.filas_error])

    hoja_errores = wb.create_sheet("Errores")
    hoja_errores.append(["Fila", "Columna", "Valor recibido", "Mensaje"])
    for error in obtener_todos_los_errores_por_carga(db, carga.id):
        hoja_errores.append([error.fila, error.columna, error.valor_recibido, error.mensaje])

    buffer = BytesIO()
    wb.save(buffer)
    buffer.seek(0)
    return buffer