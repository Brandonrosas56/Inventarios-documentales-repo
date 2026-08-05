from sqlalchemy import (
    BigInteger,
    Boolean,
    Column,
    Date,
    DateTime,
    ForeignKey,
    Integer,
    String,
    Text,
    func,
)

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
    estado = Column(String(16), nullable=False, default="PENDIENTE")


class CargaError(Base):
    __tablename__ = "carga_error"

    id = Column(BigInteger, primary_key=True)
    carga_id = Column(BigInteger, ForeignKey("carga.id"), nullable=False)
    fila = Column(Integer, nullable=False)
    columna = Column(String(64))
    mensaje = Column(Text, nullable=False)


class Inventario(Base):
    __tablename__ = "inventario"

    id = Column(BigInteger, primary_key=True)
    numero_orden = Column(Integer, nullable=False, unique=True)
    anio = Column(Integer)
    vigencia_id = Column(Integer, ForeignKey("vigencia.id"))
    objeto_id = Column(Integer, ForeignKey("objeto.id"))
    oficina_productora_id = Column(Integer, ForeignKey("oficina_productora.id"), nullable=False)
    serie_id = Column(Integer, ForeignKey("serie.id"))
    subserie_id = Column(Integer, ForeignKey("subserie.id"))
    codigo_serie_ccdu = Column(String(32))
    codigo_serie_trd = Column(String(64))
    identificacion_ud = Column(String(128))
    nombre_ud = Column(String(1024))
    descriptor = Column(String(1024))
    fecha_inicial = Column(Date, nullable=False)
    fecha_final = Column(Date, nullable=False)
    soporte_fisico = Column(Boolean, nullable=False, default=False)
    soporte_electronico = Column(Boolean, nullable=False, default=False)
    caja = Column(String(32))
    carpeta = Column(String(32))
    tomo_libro = Column(String(32))
    numero_folios = Column(String(32))
    consecutivo_bodega = Column(String(64))
    ubicacion_electronica = Column(String(256))
    cantidad_docs_elec = Column(Integer)
    tamano_docs_elec = Column(String(64))
    estado_id = Column(Integer, ForeignKey("estado_inventario.id"), nullable=False)
    observaciones = Column(String(1024))
    origen = Column(String(16))
    carga_id = Column(BigInteger, ForeignKey("carga.id"))
    creado_el = Column(DateTime(timezone=True), server_default=func.now())
    actualizado_el = Column(DateTime(timezone=True), server_default=func.now())