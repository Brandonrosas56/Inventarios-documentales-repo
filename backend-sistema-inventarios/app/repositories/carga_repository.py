from sqlalchemy.orm import Session

from app.models.carga import Carga, CargaError


def obtener_carga_por_nombre_archivo(db: Session, nombre_archivo: str) -> Carga | None:
    return db.query(Carga).filter(Carga.nombre_archivo == nombre_archivo).first()


def obtener_errores_por_carga(
    db: Session, carga_id: int, offset: int = 0, limite: int = 20
) -> list[CargaError]:
    return (
        db.query(CargaError)
        .filter(CargaError.carga_id == carga_id)
        .order_by(CargaError.fila)
        .offset(offset)
        .limit(limite)
        .all()
    )


def obtener_todos_los_errores_por_carga(db: Session, carga_id: int):
    """
    Sin paginación: se usa solo para exportar el resumen a Excel,
    no para pintar la tabla en pantalla.
    """
    return (
        db.query(CargaError)
        .filter(CargaError.carga_id == carga_id)
        .order_by(CargaError.fila)
        .yield_per(1000)
    )