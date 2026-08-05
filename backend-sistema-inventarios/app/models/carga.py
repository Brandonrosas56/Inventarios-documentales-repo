from sqlalchemy import BigInteger, Column, DateTime, ForeignKey, Integer, String, Text, func

from app.core.database import Base


class Carga(Base):
    __tablename__ = "carga"

    id = Column(BigInteger, primary_key=True)
    tipo = Column(String(16), nullable=False)
    nombre_archivo = Column(Text, nullable=False)
    fecha = Column(DateTime(timezone=True), server_default=func.now())
    total_filas = Column(Integer, nullable=False, default=0)
    filas_validas = Column(Integer, nullable=False, default=0)
    filas_error = Column(Integer, nullable=False, default=0)
    estado = Column(String(32), nullable=False, default="PENDIENTE")


class CargaError(Base):
    __tablename__ = "carga_error"

    id = Column(BigInteger, primary_key=True)
    carga_id = Column(BigInteger, ForeignKey("carga.id"), nullable=False)
    fila = Column(Integer, nullable=False)
    columna = Column(String(64))
    valor_recibido = Column(String(255))
    mensaje = Column(Text, nullable=False)