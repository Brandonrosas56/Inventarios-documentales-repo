from sqlalchemy.orm import Session

from app.repositories.catalogos_repository import (
    buscar_oficina_por_nombre,
    buscar_serie_por_nombre,
    buscar_subserie_por_nombre,
)


def _clave(texto: str | None) -> str:
    return (texto or "").strip().upper()


class CatalogoCache:
    """
    Evita repetir la misma consulta a la base miles de veces cuando
    un archivo grande tiene muchas filas con la misma oficina/serie.
    Se crea UNA VEZ por archivo procesado, no por fila.
    """

    def __init__(self) -> None:
        self._oficinas: dict[str, object] = {}
        self._series: dict[str, object] = {}
        self._subseries: dict[tuple, object] = {}

    def oficina(self, db: Session, nombre: str | None):
        clave = _clave(nombre)
        if clave not in self._oficinas:
            self._oficinas[clave] = buscar_oficina_por_nombre(db, nombre)
        return self._oficinas[clave]

    def serie(self, db: Session, nombre: str | None):
        clave = _clave(nombre)
        if clave not in self._series:
            self._series[clave] = buscar_serie_por_nombre(db, nombre)
        return self._series[clave]

    def subserie(self, db: Session, nombre: str | None, serie_id: int | None):
        clave = (serie_id, _clave(nombre))
        if clave not in self._subseries:
            self._subseries[clave] = buscar_subserie_por_nombre(db, nombre, serie_id)
        return self._subseries[clave]