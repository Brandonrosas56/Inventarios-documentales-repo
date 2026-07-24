from pydantic import BaseModel


class CargaMasivaArchivoResponse(BaseModel):
    nombre_archivo_original: str
    nombre_archivo_sistema: str
    estado: str
    mensaje: str