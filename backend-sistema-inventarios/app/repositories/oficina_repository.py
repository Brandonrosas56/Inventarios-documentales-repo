from sqlalchemy.orm import Session

from app.models.oficina_productora import OficinaProductora


def listar_oficinas(db: Session) -> list[OficinaProductora]:
    return (
        db.query(OficinaProductora)
        .filter(OficinaProductora.habilitado == True)
        .order_by(OficinaProductora.nombre)
        .all()
    )


def obtener_oficina_por_id(db: Session, oficina_id: int) -> OficinaProductora | None:
    return db.query(OficinaProductora).filter(OficinaProductora.id == oficina_id).first()