from sqlalchemy import Boolean, Column, Integer, String

from app.core.database import Base


class OficinaProductora(Base):
    __tablename__ = "oficina_productora"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(8))
    nombre = Column(String(128), nullable=False)
    unidad_administrativa_id = Column(Integer)
    vigencia_id = Column(Integer)
    habilitado = Column(Boolean, nullable=False, default=True)