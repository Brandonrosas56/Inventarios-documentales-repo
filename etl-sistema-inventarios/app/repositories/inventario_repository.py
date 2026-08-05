from sqlalchemy.dialects.postgresql import insert as pg_insert
from sqlalchemy.orm import Session

from app.models.inventario import Carga, CargaError, Inventario


def crear_carga(db: Session, nombre_archivo: str) -> Carga:
    carga = Carga(
        tipo="MASIVA",
        nombre_archivo=nombre_archivo,
        estado="PROCESANDO",
        total_filas=0,
        filas_validas=0,
        filas_error=0,
    )
    db.add(carga)
    db.commit()
    db.refresh(carga)
    return carga


def finalizar_carga(db: Session, carga: Carga, total: int, correctos: int, errores: int, estado: str) -> None:
    carga.total_filas = total
    carga.filas_validas = correctos
    carga.filas_error = errores
    carga.estado = estado
    db.commit()


# =============================================================
# INSERCIÓN MASIVA (para archivos grandes, ej. 300.000 filas)
# En vez de un INSERT/UPDATE + commit por fila, se acumulan los
# registros en memoria y se insertan/actualizan de a lotes.
# =============================================================

_COLUMNAS_INVENTARIO_A_ACTUALIZAR = [
    col.name
    for col in Inventario.__table__.columns
    if col.name not in ("id", "numero_orden", "creado_el")
]


def upsert_inventario_lote(db: Session, registros: list[dict]) -> None:
    if not registros:
        return

    stmt = pg_insert(Inventario).values(registros)

    columnas_actualizar = {
        nombre: getattr(stmt.excluded, nombre)
        for nombre in _COLUMNAS_INVENTARIO_A_ACTUALIZAR
    }

    stmt = stmt.on_conflict_do_update(
        index_elements=["numero_orden"],
        set_=columnas_actualizar,
    )

    db.execute(stmt)
    db.commit()


def registrar_errores_carga_lote(db: Session, carga_id: int, errores: list[dict]) -> None:
    if not errores:
        return

    filas = [
        {
            "carga_id": carga_id,
            "fila": e["fila"],
            "columna": e.get("columna"),
            "valor_recibido": str(e["valor"]) if e.get("valor") is not None else None,
            "mensaje": e["mensaje"],
        }
        for e in errores
    ]

    db.bulk_insert_mappings(CargaError, filas)
    db.commit()