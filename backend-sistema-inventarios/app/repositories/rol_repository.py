from sqlalchemy.orm import Session

from app.models.rol import Rol


def listar_roles(db: Session) -> list[Rol]:
    return db.query(Rol).filter(Rol.habilitado == True).order_by(Rol.nombre).all()


def obtener_rol_por_id(db: Session, rol_id: int) -> Rol | None:
    return db.query(Rol).filter(Rol.id == rol_id).first()