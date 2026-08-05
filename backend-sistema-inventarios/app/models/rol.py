from sqlalchemy import Boolean, Column, Integer, String

from app.core.database import Base


class Rol(Base):
    __tablename__ = "rol"

    id = Column(Integer, primary_key=True)
    codigo = Column(String(32), unique=True)
    nombre = Column(String(64), nullable=False)
    descripcion = Column(String(255))
    habilitado = Column(Boolean, nullable=False, default=True)