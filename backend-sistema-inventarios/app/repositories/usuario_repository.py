from sqlalchemy.orm import Session

from app.models.usuario import Usuario


def obtener_usuario_por_correo(db: Session, correo: str) -> Usuario | None:
    return db.query(Usuario).filter(Usuario.correo == correo).first()


def obtener_usuario_por_id(db: Session, usuario_id: str) -> Usuario | None:
    return db.query(Usuario).filter(Usuario.id == usuario_id).first()


def listar_usuarios(db: Session) -> list[Usuario]:
    return db.query(Usuario).order_by(Usuario.nombre_completo).all()


def crear_usuario(db: Session, datos: dict) -> Usuario:
    usuario = Usuario(**datos)
    db.add(usuario)
    db.commit()
    db.refresh(usuario)
    return usuario


def actualizar_usuario(db: Session, usuario: Usuario, datos: dict) -> Usuario:
    for campo, valor in datos.items():
        if valor is not None:
            setattr(usuario, campo, valor)
    db.commit()
    db.refresh(usuario)
    return usuario


def cambiar_estado_usuario(db: Session, usuario: Usuario, activo: bool) -> Usuario:
    usuario.activo = activo
    db.commit()
    db.refresh(usuario)
    return usuario