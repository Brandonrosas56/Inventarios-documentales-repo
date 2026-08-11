from pydantic import BaseModel


class VigenciaResponse(BaseModel):
    id: int
    codigo: str | None = None
    nombre: str

    class Config:
        from_attributes = True


class ObjetoResponse(BaseModel):
    id: int
    codigo: str | None = None
    nombre: str

    class Config:
        from_attributes = True


class SerieResponse(BaseModel):
    id: int
    codigo: str | None = None
    nombre: str

    class Config:
        from_attributes = True


class SubserieResponse(BaseModel):
    id: int
    codigo: str | None = None
    nombre: str
    serie_id: int

    class Config:
        from_attributes = True