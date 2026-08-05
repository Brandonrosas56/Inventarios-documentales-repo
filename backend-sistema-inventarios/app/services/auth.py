from sqlalchemy.orm import Session

from app.core.security import crear_access_token, verificar_password
from app.repositories.auth_repository import obtener_usuario_por_correo
from app.schemas.auth import LoginRequest, TokenResponse


def autenticar_usuario(db: Session, credenciales: LoginRequest) -> TokenResponse | None:
    usuario = obtener_usuario_por_correo(db, credenciales.correo)

    if not usuario or not usuario.activo:
        return None

    if not usuario.clave_hash or not verificar_password(credenciales.password, usuario.clave_hash):
        return None

    token = crear_access_token(
        data={
            "sub": str(usuario.id),
            "correo": usuario.correo,
            "rol": usuario.rol.nombre if usuario.rol else None,
        }
    )

    return TokenResponse(
        access_token=token,
        nombre_completo=usuario.nombre_completo,
        rol=usuario.rol.nombre if usuario.rol else None,
    )