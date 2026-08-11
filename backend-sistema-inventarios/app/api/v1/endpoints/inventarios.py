from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.schemas.inventario_schema import CrearInventarioRequest, InventarioResponse
from app.services.inventario_service import crear_registro_individual

router = APIRouter(
    prefix="/api/inventarios",
    tags=["Inventarios"],
    dependencies=[Depends(get_current_user)],
)


@router.post("", response_model=InventarioResponse, status_code=201)
def crear(
    datos: CrearInventarioRequest,
    db: Session = Depends(get_db),
    usuario_actual: dict = Depends(get_current_user),
):
    usuario_id = usuario_actual.get("sub")
    return crear_registro_individual(db, datos, usuario_id)