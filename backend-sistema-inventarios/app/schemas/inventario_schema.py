from datetime import date, datetime
from pydantic import BaseModel, model_validator


class CrearInventarioRequest(BaseModel):
    vigencia_id: int
    unidad_administrativa_id: int  # solo se usa para filtrar oficina en el frontend, no se guarda
    oficina_productora_id: int
    objeto_id: int
    serie_id: int
    subserie_id: int | None = None
    codigo_serie_ccdu: str | None = None
    identificacion_ud: str | None = None
    nombre_ud: str
    descriptor: str | None = None
    fecha_inicial: date
    fecha_final: date
    soporte_fisico: bool = False
    soporte_electronico: bool = False
    caja: str | None = None
    carpeta: str | None = None
    tomo_libro: str | None = None
    numero_folios: str | None = None
    ubicacion_electronica: str | None = None
    cantidad_docs_elec: int | None = None
    tamano_docs_elec: str | None = None
    observaciones: str | None = None

    @model_validator(mode="after")
    def validar_soporte(self):
        if not self.soporte_fisico and not self.soporte_electronico:
            raise ValueError("Debe seleccionar al menos un tipo de soporte (físico o electrónico).")
        return self

    @model_validator(mode="after")
    def validar_fechas(self):
        if self.fecha_final < self.fecha_inicial:
            raise ValueError("La fecha final no puede ser anterior a la fecha inicial.")
        return self


class InventarioResponse(BaseModel):
    id: int
    numero_orden: int
    codigo_serie_trd: str | None = None
    nombre_ud: str
    fecha_inicial: date
    fecha_final: date
    estado_id: int
    creado_el: datetime | None = None

    class Config:
        from_attributes = True