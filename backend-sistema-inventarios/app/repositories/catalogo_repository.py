from sqlalchemy.orm import Session

from app.models.catalogo import Vigencia, Objeto, Serie, Subserie


def listar_vigencias(db: Session) -> list[Vigencia]:
    return db.query(Vigencia).filter(Vigencia.habilitado == True).order_by(Vigencia.nombre).all()


def listar_objetos(db: Session) -> list[Objeto]:
    return db.query(Objeto).filter(Objeto.habilitado == True).order_by(Objeto.nombre).all()


def listar_series(db: Session, oficina_productora_id: int | None = None) -> list[Serie]:
    query = db.query(Serie).filter(Serie.habilitado == True)
    if oficina_productora_id is not None:
        query = query.filter(Serie.oficina_productora_id == oficina_productora_id)
    return query.order_by(Serie.nombre).all()


def listar_subseries(db: Session, serie_id: int | None = None) -> list[Subserie]:
    query = db.query(Subserie).filter(Subserie.habilitado == True)
    if serie_id is not None:
        query = query.filter(Subserie.serie_id == serie_id)
    return query.order_by(Subserie.nombre).all()


def obtener_serie_por_id(db: Session, serie_id: int) -> Serie | None:
    return db.query(Serie).filter(Serie.id == serie_id).first()


def obtener_subserie_por_id(db: Session, subserie_id: int) -> Subserie | None:
    return db.query(Subserie).filter(Subserie.id == subserie_id).first()


def obtener_vigencia_por_id(db: Session, vigencia_id: int) -> Vigencia | None:
    return db.query(Vigencia).filter(Vigencia.id == vigencia_id).first()


def obtener_objeto_por_id(db: Session, objeto_id: int) -> Objeto | None:
    return db.query(Objeto).filter(Objeto.id == objeto_id).first()