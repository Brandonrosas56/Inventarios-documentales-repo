MAPEO_ENCABEZADOS = {
    "NO. ORD.": "numero_orden",
    "UNIDAD ADMINISTRATIVA": "unidad_administrativa",
    "OFICINA PRODUCTORA": "oficina_productora",
    "CODIGO": "codigo",
    "SERIE": "serie",
    "SUBSERIE": "subserie",
    "ASUNTO": "asunto",
    "DESCRIPTOR": "descriptor",
    "INICIAL": "fecha_inicial",
    "FINAL": "fecha_final",
    "CAJA": "caja",
    "CARPETA": "carpeta",
    "TOMO": "tomo_libro",
    "NO. DE FOLIOS": "numero_folios",
    "OTRO": "otro",
    "SOPORTE": "soporte",
    "CONSECUTIVO DE BODEGA": "consecutivo_bodega",
    "OBSERVACIONES": "observaciones",
}


def traducir_encabezado(encabezado_excel: str) -> str:
    return MAPEO_ENCABEZADOS.get(encabezado_excel, encabezado_excel)