from pathlib import Path

from app.core.database import get_session
from app.services.file_service import mover_a_errores, mover_a_salida
from app.services.catalogo_cache_service import CatalogoCache
from app.validators.structure_validator import validar_estructura_basica
from app.validators.fuid_validator import validar_registro_fuid
from app.readers.fuid_reader import leer_fuid
from app.services.inventario_mapper_service import construir_datos_inventario
from app.repositories.catalogos_repository import obtener_estado_por_codigo
from app.repositories.inventario_repository import (
    crear_carga,
    finalizar_carga,
    registrar_errores_carga_lote,
    upsert_inventario_lote,
)

ESTADO_POR_DEFECTO = "ACTIVO"
TAMANIO_LOTE = 1000


def procesar_archivo_fuid(archivo: Path) -> None:
    print(f"[ETL] Procesando archivo: {archivo.name}", flush=True)

    resultado_estructura = validar_estructura_basica(archivo)

    if not resultado_estructura["ok"]:
        destino = mover_a_errores(archivo)
        print(
            f"[ETL] Archivo rechazado: {archivo.name}. "
            f"Motivo: {resultado_estructura['mensaje']}. "
            f"Movido a: {destino}",
            flush=True,
        )
        return

    with get_session() as db:
        carga = crear_carga(db, archivo.name)

        estado = obtener_estado_por_codigo(db, ESTADO_POR_DEFECTO)
        if estado is None:
            finalizar_carga(db, carga, 0, 0, 0, "FALLIDO")
            destino = mover_a_errores(archivo)
            print(
                f"[ETL] No existe el estado '{ESTADO_POR_DEFECTO}' en el catálogo. "
                f"Movido a: {destino}",
                flush=True,
            )
            return

        cache = CatalogoCache()

        total_registros = 0
        registros_correctos = 0
        registros_error = 0

        lote_validos: list[dict] = []
        lote_errores: list[dict] = []

        try:
            for registro in leer_fuid(archivo):
                total_registros += 1
                fila = registro["fila_excel"]

                resultado_validacion = validar_registro_fuid(registro)

                if not resultado_validacion["ok"]:
                    registros_error += 1
                    for error in resultado_validacion["errores"]:
                        lote_errores.append({
                            "fila": fila,
                            "columna": error["campo"],
                            "valor": error.get("valor"),
                            "mensaje": error["mensaje"],
                        })
                    continue

                datos_inventario, errores_insercion = construir_datos_inventario(
                    db, registro["datos"], cache, estado.id
                )

                if errores_insercion:
                    registros_error += 1
                    for mensaje in errores_insercion:
                        lote_errores.append({
                            "fila": fila,
                            "columna": None,
                            "valor": None,
                            "mensaje": mensaje,
                        })
                    continue

                lote_validos.append(datos_inventario)
                registros_correctos += 1

                if len(lote_validos) >= TAMANIO_LOTE:
                    upsert_inventario_lote(db, lote_validos)
                    print(f"[ETL] Lote insertado: {len(lote_validos)} registros (fila {fila}).", flush=True)
                    lote_validos.clear()

                if len(lote_errores) >= TAMANIO_LOTE:
                    registrar_errores_carga_lote(db, carga.id, lote_errores)
                    lote_errores.clear()

            # Insertar lo que haya quedado sin llegar a completar un lote
            upsert_inventario_lote(db, lote_validos)
            registrar_errores_carga_lote(db, carga.id, lote_errores)

            estado_final = "COMPLETADO" if registros_error == 0 else "COMPLETADO_CON_ERRORES"
            finalizar_carga(db, carga, total_registros, registros_correctos, registros_error, estado_final)

            destino = mover_a_salida(archivo)

            print(
                f"[ETL] Archivo procesado: {archivo.name}. "
                f"Total: {total_registros}. Correctos: {registros_correctos}. "
                f"Errores: {registros_error}. Movido a: {destino}",
                flush=True,
            )

        except Exception as exc:
            db.rollback()
            finalizar_carga(db, carga, total_registros, registros_correctos, registros_error, "FALLIDO")
            destino = mover_a_errores(archivo)
            print(
                f"[ETL] Error inesperado procesando {archivo.name}: {exc}. "
                f"Movido a: {destino}",
                flush=True,
            )