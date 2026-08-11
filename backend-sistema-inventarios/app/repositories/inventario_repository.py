from sqlalchemy import text
from sqlalchemy.orm import Session

from app.models.inventario import Inventario


def generar_siguiente_numero_orden(db: Session) -> int:
    resultado = db.execute(
        text("SELECT nextval('seq_inventario_numero_orden')")
    ).scalar()
    return resultado


def crear_inventario(db: Session, datos: dict) -> Inventario:
    registro = Inventario(**datos)
    db.add(registro)
    db.commit()
    db.refresh(registro)
    return registro


def obtener_inventario_por_id(db: Session, inventario_id: int) -> Inventario | None:
    return db.query(Inventario).filter(Inventario.id == inventario_id).first()