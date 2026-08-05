from sqlalchemy.orm import Session

from app.models.usuario import Usuario


def obtener_usuario_por_correo(db: Session, correo: str) -> Usuario | None:
    return db.query(Usuario).filter(Usuario.correo == correo).first()