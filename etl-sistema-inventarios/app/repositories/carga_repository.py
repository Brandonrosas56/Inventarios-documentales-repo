from sqlalchemy.orm import Session

from app.models.carga import Carga, CargaError


def obtener_carga_por_nombre_archivo(db: Session, nombre_archivo: str) -> Carga | None:
    return db.query(Carga).filter(Carga.nombre_archivo == nombre_archivo).first()


def obtener_errores_por_carga(db: Session, carga_id: int) -> list[CargaError]:
    return (
        db.query(CargaError)
        .filter(CargaError.carga_id == carga_id)
        .order_by(CargaError.fila)
        .all()
    )