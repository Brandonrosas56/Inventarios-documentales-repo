from fastapi import APIRouter, File, UploadFile

from app.schemas.cargas_masivas_schema import CargaMasivaArchivoResponse
from app.services.cargas_masivas_service import recibir_archivo_carga_masiva


router = APIRouter(
    prefix="/api/cargas-masivas",
    tags=["Cargas masivas"],
)


@router.post("", response_model=CargaMasivaArchivoResponse, status_code=201)
def cargar_archivo_masivo(
    archivo: UploadFile = File(...),
):
    return recibir_archivo_carga_masiva(archivo)