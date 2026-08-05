from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.schemas.usuario_schema import OficinaResponse
from app.services.usuario_service import listar_oficinas

router = APIRouter(
    prefix="/api/oficinas",
    tags=["Oficinas"],
    dependencies=[Depends(get_current_user)],
)


@router.get("", response_model=list[OficinaResponse])
def listar(db: Session = Depends(get_db)):
    return listar_oficinas(db)