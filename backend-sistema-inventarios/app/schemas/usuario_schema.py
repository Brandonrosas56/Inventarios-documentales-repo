from pydantic import BaseModel, EmailStr
from uuid import UUID


class RolResponse(BaseModel):
    id: int
    codigo: str
    nombre: str

    class Config:
        from_attributes = True


class OficinaResponse(BaseModel):
    id: int
    codigo: str | None = None
    nombre: str

    class Config:
        from_attributes = True


class UsuarioResponse(BaseModel):
    id: UUID
    nombre_completo: str
    correo: str
    cargo: str | None = None
    tipo_documento: str | None = None
    numero_documento: str | None = None
    activo: bool
    rol: RolResponse | None = None
    oficina_productora: OficinaResponse | None = None

    class Config:
        from_attributes = True


class UsuarioCreateRequest(BaseModel):
    nombre_completo: str
    correo: EmailStr
    password: str
    cargo: str | None = None
    tipo_documento: str | None = None
    numero_documento: str | None = None
    rol_id: int
    oficina_productora_id: int | None = None


class UsuarioUpdateRequest(BaseModel):
    nombre_completo: str | None = None
    correo: EmailStr | None = None
    cargo: str | None = None
    tipo_documento: str | None = None
    numero_documento: str | None = None
    rol_id: int | None = None
    oficina_productora_id: int | None = None


class CambiarEstadoRequest(BaseModel):
    activo: bool