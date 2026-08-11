from fastapi import HTTPException
from sqlalchemy.orm import Session

from app.repositories.inventario_repository import (
    generar_siguiente_numero_orden,
    crear_inventario,
)
from app.repositories.catalogo_repository import (
    obtener_serie_por_id,
    obtener_subserie_por_id,
    obtener_vigencia_por_id,
    obtener_objeto_por_id,
)
from app.repositories.oficina_repository import obtener_oficina_por_id
from app.repositories.rol_repository import obtener_rol_por_id  # noqa: F401 (reservado para reglas por rol, etapa 3)
from app.schemas.inventario_schema import CrearInventarioRequest, InventarioResponse

ESTADO_INICIAL = "PENDIENTE"


def _obtener_estado_pendiente_id(db: Session) -> int:
    from sqlalchemy import text
    fila = db.execute(
        text("SELECT id FROM estado_inventario WHERE codigo = :codigo"),
        {"codigo": ESTADO_INICIAL},
    ).first()
    if fila is None:
        raise HTTPException(
            status_code=400,
            detail=f"No existe el estado '{ESTADO_INICIAL}' en el catálogo. Aplicá la migración de estados.",
        )
    return fila[0]


def crear_registro_individual(db: Session, datos: CrearInventarioRequest, usuario_id: str) -> InventarioResponse:
    if not obtener_vigencia_por_id(db, datos.vigencia_id):
        raise HTTPException(status_code=400, detail="La vigencia seleccionada no existe.")

    oficina = obtener_oficina_por_id(db, datos.oficina_productora_id)
    if not oficina:
        raise HTTPException(status_code=400, detail="La oficina productora seleccionada no existe.")

    if not obtener_objeto_por_id(db, datos.objeto_id):
        raise HTTPException(status_code=400, detail="El objeto seleccionado no existe.")

    serie = obtener_serie_por_id(db, datos.serie_id)
    if not serie:
        raise HTTPException(status_code=400, detail="La serie seleccionada no existe.")

    subserie = None
    if datos.subserie_id is not None:
        subserie = obtener_subserie_por_id(db, datos.subserie_id)
        if not subserie:
            raise HTTPException(status_code=400, detail="La subserie seleccionada no existe.")

    codigo_serie_trd = serie.codigo
    if subserie is not None and subserie.codigo:
        codigo_serie_trd = f"{serie.codigo}-{subserie.codigo}"

    numero_orden = generar_siguiente_numero_orden(db)
    estado_id = _obtener_estado_pendiente_id(db)

    nuevo = crear_inventario(db, {
        "numero_orden": numero_orden,
        "anio": datos.fecha_inicial.year,
        "vigencia_id": datos.vigencia_id,
        "objeto_id": datos.objeto_id,
        "oficina_productora_id": datos.oficina_productora_id,
        "serie_id": datos.serie_id,
        "subserie_id": datos.subserie_id,
        "codigo_serie_ccdu": datos.codigo_serie_ccdu,
        "codigo_serie_trd": codigo_serie_trd,
        "identificacion_ud": datos.identificacion_ud,
        "nombre_ud": datos.nombre_ud,
        "descriptor": datos.descriptor,
        "fecha_inicial": datos.fecha_inicial,
        "fecha_final": datos.fecha_final,
        "soporte_fisico": datos.soporte_fisico,
        "soporte_electronico": datos.soporte_electronico,
        "caja": datos.caja,
        "carpeta": datos.carpeta,
        "tomo_libro": datos.tomo_libro,
        "numero_folios": datos.numero_folios,
        "ubicacion_electronica": datos.ubicacion_electronica,
        "cantidad_docs_elec": datos.cantidad_docs_elec,
        "tamano_docs_elec": datos.tamano_docs_elec,
        "observaciones": datos.observaciones,
        "estado_id": estado_id,
        "origen": "MANUAL",
        "creado_por": usuario_id,
        "actualizado_por": usuario_id,
    })

    return InventarioResponse.model_validate(nuevo)