import uuid

from sqlalchemy import Boolean, Column, ForeignKey, Integer, String, DateTime, func
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import relationship

from app.core.database import Base
from app.models.rol import Rol  # noqa: F401
from app.models.oficina_productora import OficinaProductora  # noqa: F401


class Usuario(Base):
    __tablename__ = "usuario"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    nombre_completo = Column(String, nullable=False)
    correo = Column(String, nullable=False, unique=True)
    clave_hash = Column(String)
    cargo = Column(String)
    tipo_documento = Column(String(4))
    numero_documento = Column(String)
    rol_id = Column(Integer, ForeignKey("rol.id"))
    oficina_productora_id = Column(Integer, ForeignKey("oficina_productora.id"))
    activo = Column(Boolean, nullable=False, default=True)
    creado_el = Column(DateTime(timezone=True), server_default=func.now())
    rol = relationship("Rol", lazy="joined")
    oficina_productora = relationship("OficinaProductora", lazy="joined")