from sqlalchemy import Boolean, Column, ForeignKey, Integer, String
from app.core.database import Base


class Vigencia(Base):
    __tablename__ = "vigencia"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(64), nullable=False)
    habilitado = Column(Boolean, nullable=False, default=True)


class EntidadProductora(Base):
    __tablename__ = "entidad_productora"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(128), nullable=False)


class UnidadAdministrativa(Base):
    __tablename__ = "unidad_administrativa"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(128), nullable=False)
    vigencia_id = Column(Integer, ForeignKey("vigencia.id"))
    entidad_id = Column(Integer, ForeignKey("entidad_productora.id"))
    habilitado = Column(Boolean, nullable=False, default=True)


class OficinaProductora(Base):
    __tablename__ = "oficina_productora"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(128), nullable=False)
    unidad_administrativa_id = Column(Integer, ForeignKey("unidad_administrativa.id"))
    vigencia_id = Column(Integer, ForeignKey("vigencia.id"))
    habilitado = Column(Boolean, nullable=False, default=True)


class Serie(Base):
    __tablename__ = "serie"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(16))
    nombre = Column(String(128), nullable=False)
    oficina_productora_id = Column(Integer, ForeignKey("oficina_productora.id"))
    vigencia_id = Column(Integer, ForeignKey("vigencia.id"))
    habilitado = Column(Boolean, nullable=False, default=True)


class Subserie(Base):
    __tablename__ = "subserie"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(16))
    nombre = Column(String(128), nullable=False)
    serie_id = Column(Integer, ForeignKey("serie.id"), nullable=False)
    habilitado = Column(Boolean, nullable=False, default=True)


class Objeto(Base):
    __tablename__ = "objeto"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(64), nullable=False)
    habilitado = Column(Boolean, nullable=False, default=True)


class EstadoInventario(Base):
    __tablename__ = "estado_inventario"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(16))
    nombre = Column(String(32), nullable=False)
    orden = Column(Integer)