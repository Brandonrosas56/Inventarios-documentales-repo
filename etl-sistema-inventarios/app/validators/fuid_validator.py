from datetime import datetime


CAMPOS_FUID = {

    "numero_orden": {
        "tipo": "INTEGER",
        "obligatorio": True,
    },

    "unidad_administrativa": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": True,
    },

    "oficina_productora": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "codigo": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "serie": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "subserie": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "asunto": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "descriptor": {
        "tipo": "VARCHAR",
        "longitud": 1024,
        "obligatorio": False,
    },

    "fecha_inicial": {
        "tipo": "DATE",
        "obligatorio": True,
    },

    "fecha_final": {
        "tipo": "DATE",
        "obligatorio": True,
    },

    "soporte": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": True,
    },

    "caja": {
        "tipo": "INTEGER",
        "obligatorio": False,
    },

    "carpeta": {
        "tipo": "INTEGER",
        "obligatorio": False,
    },

    "tomo_libro": {
        "tipo": "VARCHAR",
        "longitud": 16,
        "obligatorio": False,
    },

    "numero_folios": {
        "tipo": "VARCHAR",
        "longitud": 16,
        "obligatorio": False,
    },

    "otro": {
        "tipo": "VARCHAR",
        "longitud": 16,
        "obligatorio": False,
    },

    "consecutivo_bodega": {
        "tipo": "INTEGER",
        "longitud": 16,
        "obligatorio": False,
    },

    "observaciones": {
        "tipo": "VARCHAR",
        "longitud": 1024,
        "obligatorio": False,
    },
}


def validar_obligatorio(campo, valor, regla):
    if regla["obligatorio"] and (valor is None or str(valor).strip() == ""):
        return f"El campo {campo} es obligatorio."
    return None


def validar_tipo(campo, valor, regla):
    if valor is None:
        return None

    tipo = regla["tipo"]

    if tipo == "INTEGER":
        if isinstance(valor, bool):
            return f"El campo {campo} debe ser entero."

        if not isinstance(valor, int):
            try:
                int(valor)
            except Exception:
                return f"El campo {campo} debe ser entero."

    if tipo == "DATE":
        if isinstance(valor, datetime):
            return None

        if isinstance(valor, str):
            formatos = ["%Y-%m-%d", "%Y%m%d", "%d/%m/%Y"]

            for formato in formatos:
                try:
                    datetime.strptime(valor, formato)
                    return None
                except Exception:
                    pass

            return f"El campo {campo} no tiene formato de fecha válido."

    return None


def validar_longitud(campo, valor, regla):
    if valor is None:
        return None

    longitud = regla.get("longitud")

    if not longitud:
        return None

    if len(str(valor)) > longitud:
        return f"El campo {campo} supera la longitud máxima permitida ({longitud})."

    return None


def validar_registro_fuid(registro: dict) -> dict:
    errores = []
    datos = registro.get("datos", {})

    for campo, regla in CAMPOS_FUID.items():
        valor = datos.get(campo)

        error = validar_obligatorio(campo, valor, regla)
        if error:
            errores.append({"campo": campo, "mensaje": error, "valor": valor})
            continue

        error = validar_tipo(campo, valor, regla)
        if error:
            errores.append({"campo": campo, "mensaje": error, "valor": valor})

        error = validar_longitud(campo, valor, regla)
        if error:
            errores.append({"campo": campo, "mensaje": error, "valor": valor})

    return {
        "ok": len(errores) == 0,
        "fila_excel": registro.get("fila_excel"),
        "errores": errores,
    }