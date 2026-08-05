from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.schemas.usuario_schema import RolResponse
from app.services.usuario_service import listar_roles

router = APIRouter(
    prefix="/api/roles",
    tags=["Roles"],
    dependencies=[Depends(get_current_user)],
)


@router.get("", response_model=list[RolResponse])
def listar(db: Session = Depends(get_db)):
    return listar_roles(db)