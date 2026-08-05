from datetime import datetime

from sqlalchemy.orm import Session

ORIGEN_CARGA_MASIVA = "CARGA_MASIVA"


def _parsear_fecha(valor):
    if valor is None:
        return None

    if isinstance(valor, datetime):
        return valor.date()

    if isinstance(valor, str):
        for formato in ("%Y-%m-%d", "%Y%m%d", "%d/%m/%Y"):
            try:
                return datetime.strptime(valor, formato).date()
            except ValueError:
                continue

    return None


def construir_datos_inventario(db: Session, datos: dict, cache, estado_id: int) -> tuple[dict | None, list[str]]:
    """
    Devuelve (datos_listos_para_insertar, errores_bloqueantes).

    'cache' es una instancia de CatalogoCache (se crea UNA VEZ por
    archivo, no por fila) y 'estado_id' ya viene resuelto de antemano
    para no consultarlo en cada fila.
    """
    errores: list[str] = []

    oficina = cache.oficina(db, datos.get("oficina_productora"))
    if oficina is None:
        errores.append(
            f"No se encontró la oficina productora '{datos.get('oficina_productora')}' en el catálogo."
        )

    fecha_inicial = _parsear_fecha(datos.get("fecha_inicial"))
    if fecha_inicial is None:
        errores.append("La fecha inicial es obligatoria para insertar el registro y no es válida o está vacía.")

    fecha_final = _parsear_fecha(datos.get("fecha_final"))
    if fecha_final is None:
        errores.append("La fecha final es obligatoria para insertar el registro y no es válida o está vacía.")

    if errores:
        return None, errores

    serie = cache.serie(db, datos.get("serie"))
    subserie = cache.subserie(db, datos.get("subserie"), serie.id if serie else None)

    soporte_texto = (datos.get("soporte") or "").strip().upper()

    datos_inventario = {
        "numero_orden": int(datos["numero_orden"]),
        "vigencia_id": None,
        "oficina_productora_id": oficina.id,
        "serie_id": serie.id if serie else None,
        "subserie_id": subserie.id if subserie else None,
        "objeto_id": None,
        "codigo_serie_ccdu": None,
        "codigo_serie_trd": datos.get("codigo"),
        "identificacion_ud": None,
        "nombre_ud": datos.get("asunto"),
        "descriptor": datos.get("descriptor"),
        "fecha_inicial": fecha_inicial,
        "fecha_final": fecha_final,
        "soporte_fisico": soporte_texto == "FISICO",
        "soporte_electronico": soporte_texto == "ELECTRONICO",
        "caja": str(datos.get("caja")) if datos.get("caja") is not None else None,
        "carpeta": str(datos.get("carpeta")) if datos.get("carpeta") is not None else None,
        "tomo_libro": datos.get("tomo_libro"),
        "numero_folios": str(datos.get("numero_folios")) if datos.get("numero_folios") is not None else None,
        "consecutivo_bodega": str(datos.get("consecutivo_bodega")) if datos.get("consecutivo_bodega") is not None else None,
        "observaciones": datos.get("observaciones"),
        "estado_id": estado_id,
        "origen": ORIGEN_CARGA_MASIVA,
    }

    return datos_inventario, []