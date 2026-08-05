from sqlalchemy.orm import Session
from fastapi import HTTPException

from app.core.security import hashear_password
from app.repositories.auth_repository import obtener_usuario_por_correo
from app.repositories.usuario_repository import (
    obtener_usuario_por_id,
    listar_usuarios as _listar_usuarios,
    crear_usuario as _crear_usuario,
    actualizar_usuario as _actualizar_usuario,
    cambiar_estado_usuario as _cambiar_estado_usuario,
)
from app.repositories.rol_repository import listar_roles as _listar_roles, obtener_rol_por_id
from app.repositories.oficina_repository import (
    listar_oficinas as _listar_oficinas,
    obtener_oficina_por_id,
)
from app.schemas.usuario_schema import (
    UsuarioCreateRequest,
    UsuarioUpdateRequest,
    UsuarioResponse,
    RolResponse,
    OficinaResponse,
)

CODIGO_ROL_OPERATIVO = "OPERATIVO"


def listar_usuarios(db: Session) -> list[UsuarioResponse]:
    return [UsuarioResponse.model_validate(u) for u in _listar_usuarios(db)]


def obtener_usuario(db: Session, usuario_id: str) -> UsuarioResponse:
    usuario = obtener_usuario_por_id(db, usuario_id)
    if usuario is None:
        raise HTTPException(status_code=404, detail="Usuario no encontrado.")
    return UsuarioResponse.model_validate(usuario)


def listar_roles(db: Session) -> list[RolResponse]:
    return [RolResponse.model_validate(r) for r in _listar_roles(db)]


def listar_oficinas(db: Session) -> list[OficinaResponse]:
    return [OficinaResponse.model_validate(o) for o in _listar_oficinas(db)]


def _validar_oficina_para_operativo(db: Session, rol_id: int | None, oficina_productora_id: int | None) -> None:
    if rol_id is None:
        return

    rol = obtener_rol_por_id(db, rol_id)
    if rol is not None and rol.codigo == CODIGO_ROL_OPERATIVO and oficina_productora_id is None:
        raise HTTPException(
            status_code=400,
            detail="Los usuarios con rol Operativo deben tener una oficina productora asignada.",
        )


def crear_usuario(db: Session, datos: UsuarioCreateRequest) -> UsuarioResponse:
    if obtener_usuario_por_correo(db, datos.correo):
        raise HTTPException(status_code=400, detail="Ya existe un usuario con ese correo.")

    if not obtener_rol_por_id(db, datos.rol_id):
        raise HTTPException(status_code=400, detail="El rol seleccionado no existe.")

    if datos.oficina_productora_id is not None and not obtener_oficina_por_id(db, datos.oficina_productora_id):
        raise HTTPException(status_code=400, detail="La oficina productora seleccionada no existe.")

    _validar_oficina_para_operativo(db, datos.rol_id, datos.oficina_productora_id)

    nuevo = _crear_usuario(db, {
        "nombre_completo": datos.nombre_completo,
        "correo": datos.correo,
        "clave_hash": hashear_password(datos.password),
        "cargo": datos.cargo,
        "tipo_documento": datos.tipo_documento,
        "numero_documento": datos.numero_documento,
        "rol_id": datos.rol_id,
        "oficina_productora_id": datos.oficina_productora_id,
        "activo": True,
    })

    return UsuarioResponse.model_validate(nuevo)


def actualizar_usuario(db: Session, usuario_id: str, datos: UsuarioUpdateRequest) -> UsuarioResponse:
    usuario = obtener_usuario_por_id(db, usuario_id)
    if usuario is None:
        raise HTTPException(status_code=404, detail="Usuario no encontrado.")

    campos_actualizados = datos.model_dump(exclude_unset=True)

    if "rol_id" in campos_actualizados and not obtener_rol_por_id(db, campos_actualizados["rol_id"]):
        raise HTTPException(status_code=400, detail="El rol seleccionado no existe.")

    if campos_actualizados.get("oficina_productora_id") is not None:
        if not obtener_oficina_por_id(db, campos_actualizados["oficina_productora_id"]):
            raise HTTPException(status_code=400, detail="La oficina productora seleccionada no existe.")

    if datos.correo is not None and datos.correo != usuario.correo:
        existente = obtener_usuario_por_correo(db, datos.correo)
        if existente is not None and str(existente.id) != str(usuario_id):
            raise HTTPException(status_code=400, detail="Ya existe otro usuario con ese correo.")

    rol_id_final = campos_actualizados.get("rol_id", usuario.rol_id)
    oficina_final = campos_actualizados.get("oficina_productora_id", usuario.oficina_productora_id)
    _validar_oficina_para_operativo(db, rol_id_final, oficina_final)

    actualizado = _actualizar_usuario(db, usuario, campos_actualizados)
    return UsuarioResponse.model_validate(actualizado)


def cambiar_estado_usuario(db: Session, usuario_id: str, activo: bool) -> UsuarioResponse:
    usuario = obtener_usuario_por_id(db, usuario_id)
    if usuario is None:
        raise HTTPException(status_code=404, detail="Usuario no encontrado.")

    actualizado = _cambiar_estado_usuario(db, usuario, activo)
    return UsuarioResponse.model_validate(actualizado)