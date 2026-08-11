from sqlalchemy import Boolean, Column, Integer, String

from app.core.database import Base


class Vigencia(Base):
    __tablename__ = "vigencia"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(64), nullable=False)
    habilitado = Column(Boolean, nullable=False, default=True)


class Objeto(Base):
    __tablename__ = "objeto"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(128), nullable=False)
    habilitado = Column(Boolean, nullable=False, default=True)


class Serie(Base):
    __tablename__ = "serie"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(16))
    nombre = Column(String(128), nullable=False)
    oficina_productora_id = Column(Integer)
    vigencia_id = Column(Integer)
    habilitado = Column(Boolean, nullable=False, default=True)


class Subserie(Base):
    __tablename__ = "subserie"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(16))
    nombre = Column(String(128), nullable=False)
    serie_id = Column(Integer, nullable=False)
    habilitado = Column(Boolean, nullable=False, default=True)