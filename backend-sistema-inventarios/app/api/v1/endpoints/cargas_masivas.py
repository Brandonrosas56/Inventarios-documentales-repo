from fastapi import APIRouter, Depends, File, Query, UploadFile
from fastapi.responses import StreamingResponse
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.schemas.cargas_masivas_schema import CargaMasivaArchivoResponse, EstadoCargaResponse
from app.services.cargas_masivas_service import (
    consultar_estado_carga_masiva,
    generar_resumen_excel,
    recibir_archivo_carga_masiva,
)


router = APIRouter(
    prefix="/api/cargas-masivas",
    tags=["Cargas masivas"],
    dependencies=[Depends(get_current_user)],
)


@router.post("", response_model=CargaMasivaArchivoResponse, status_code=201)
def cargar_archivo_masivo(
    archivo: UploadFile = File(...),
):
    return recibir_archivo_carga_masiva(archivo)


@router.get("/{nombre_archivo_sistema}", response_model=EstadoCargaResponse)
def obtener_estado_carga_masiva(
    nombre_archivo_sistema: str,
    pagina: int = Query(default=1, ge=1),
    tamano_pagina: int = Query(default=20, ge=1, le=100),
    db: Session = Depends(get_db),
):
    return consultar_estado_carga_masiva(db, nombre_archivo_sistema, pagina, tamano_pagina)


@router.get("/{nombre_archivo_sistema}/resumen")
def descargar_resumen_carga_masiva(
    nombre_archivo_sistema: str,
    db: Session = Depends(get_db),
):
    buffer = generar_resumen_excel(db, nombre_archivo_sistema)
    nombre_descarga = f"resumen_{nombre_archivo_sistema.replace('.xlsx', '')}.xlsx"

    return StreamingResponse(
        buffer,
        media_type="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
        headers={"Content-Disposition": f'attachment; filename="{nombre_descarga}"'},
    )