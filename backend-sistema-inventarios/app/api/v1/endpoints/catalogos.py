from fastapi import APIRouter, Depends, Query
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.core.dependencies import get_current_user
from app.repositories.catalogo_repository import (
    listar_vigencias,
    listar_objetos,
    listar_series,
    listar_subseries,
)
from app.schemas.catalogos_schema import (
    VigenciaResponse,
    ObjetoResponse,
    SerieResponse,
    SubserieResponse,
)

router = APIRouter(
    prefix="/api/catalogos",
    tags=["Catálogos"],
    dependencies=[Depends(get_current_user)],
)


@router.get("/vigencias", response_model=list[VigenciaResponse])
def vigencias(db: Session = Depends(get_db)):
    return listar_vigencias(db)


@router.get("/objetos", response_model=list[ObjetoResponse])
def objetos(db: Session = Depends(get_db)):
    return listar_objetos(db)


@router.get("/series", response_model=list[SerieResponse])
def series(
    oficina_productora_id: int | None = Query(default=None),
    db: Session = Depends(get_db),
):
    return listar_series(db, oficina_productora_id)


@router.get("/subseries", response_model=list[SubserieResponse])
def subseries(
    serie_id: int | None = Query(default=None),
    db: Session = Depends(get_db),
):
    return listar_subseries(db, serie_id)