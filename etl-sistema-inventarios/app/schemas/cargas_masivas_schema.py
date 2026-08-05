from pydantic import BaseModel


class CargaMasivaArchivoResponse(BaseModel):
    nombre_archivo_original: str
    nombre_archivo_sistema: str
    estado: str


class ErrorCargaItem(BaseModel):
    fila: int
    columna: str | None = None
    valor: str | None = None
    mensaje: str


class EstadoCargaResponse(BaseModel):
    total: int
    correctos: int
    errores: int
    estado: str
    detalle_errores: list[ErrorCargaItem] = []