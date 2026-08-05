from sqlalchemy.orm import Session
from app.models.catalogos import (EstadoInventario, Objeto, OficinaProductora, Serie, Subserie)


def _normalizar(texto: str | None) -> str | None:
    if texto is None:
        return None
    texto = str(texto).strip()
    return texto if texto else None


def buscar_oficina_por_nombre(db: Session, nombre: str | None) -> OficinaProductora | None:
    nombre = _normalizar(nombre)
    if nombre is None:
        return None
    return (
        db.query(OficinaProductora)
        .filter(OficinaProductora.nombre.ilike(nombre))
        .first()
    )


def buscar_serie_por_nombre(db: Session, nombre: str | None) -> Serie | None:
    nombre = _normalizar(nombre)
    if nombre is None:
        return None
    return db.query(Serie).filter(Serie.nombre.ilike(nombre)).first()


def buscar_subserie_por_nombre(db: Session, nombre: str | None, serie_id: int | None) -> Subserie | None:
    nombre = _normalizar(nombre)
    if nombre is None:
        return None
    query = db.query(Subserie).filter(Subserie.nombre.ilike(nombre))
    if serie_id is not None:
        query = query.filter(Subserie.serie_id == serie_id)
    return query.first()


def buscar_objeto_por_nombre(db: Session, nombre: str | None) -> Objeto | None:
    nombre = _normalizar(nombre)
    if nombre is None:
        return None
    return db.query(Objeto).filter(Objeto.nombre.ilike(nombre)).first()


def obtener_estado_por_codigo(db: Session, codigo: str) -> EstadoInventario | None:
    return db.query(EstadoInventario).filter(EstadoInventario.codigo == codigo).first()