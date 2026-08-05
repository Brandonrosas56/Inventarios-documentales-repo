from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.schemas.usuario_schema import (
    UsuarioResponse,
    UsuarioCreateRequest,
    UsuarioUpdateRequest,
    CambiarEstadoRequest,
)
from app.services.usuario_service import (
    listar_usuarios,
    obtener_usuario,
    crear_usuario,
    actualizar_usuario,
    cambiar_estado_usuario,
)

router = APIRouter(
    prefix="/api/usuarios",
    tags=["Usuarios"],
    dependencies=[Depends(get_current_user)],
)


@router.get("", response_model=list[UsuarioResponse])
def listar(db: Session = Depends(get_db)):
    return listar_usuarios(db)


@router.get("/{usuario_id}", response_model=UsuarioResponse)
def obtener(usuario_id: str, db: Session = Depends(get_db)):
    return obtener_usuario(db, usuario_id)


@router.post("", response_model=UsuarioResponse, status_code=201)
def crear(datos: UsuarioCreateRequest, db: Session = Depends(get_db)):
    return crear_usuario(db, datos)


@router.put("/{usuario_id}", response_model=UsuarioResponse)
def actualizar(usuario_id: str, datos: UsuarioUpdateRequest, db: Session = Depends(get_db)):
    return actualizar_usuario(db, usuario_id, datos)


@router.patch("/{usuario_id}/estado", response_model=UsuarioResponse)
def cambiar_estado(usuario_id: str, datos: CambiarEstadoRequest, db: Session = Depends(get_db)):
    return cambiar_estado_usuario(db, usuario_id, datos.activo)