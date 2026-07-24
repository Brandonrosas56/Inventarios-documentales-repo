from datetime import datetime


CAMPOS_FUID = {

    "NO. ORD.": {
        "tipo": "INTEGER",
        "obligatorio": True,
    },

    "UNIDAD ADMINISTRATIVA": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": True,
    },

    "OFICINA PRODUCTORA": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "CODIGO": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "SERIE": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "SUBSERIE": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "ASUNTO": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "DESCRIPTOR DE IDENTIFICACIÓN": {
        "tipo": "VARCHAR",
        "longitud": 1024,
        "obligatorio": False,
    },

    "FECHA INICIAL": {
        "tipo": "DATE",
        "obligatorio": False,
    },

    "FECHA FINAL": {
        "tipo": "DATE",
        "obligatorio": False,
    },

    "SOPORTE": {
        "tipo": "VARCHAR",
        "longitud": 128,
        "obligatorio": False,
    },

    "CAJA": {
        "tipo": "INTEGER",
        "obligatorio": False,
    },

    "CARPETA": {
        "tipo": "INTEGER",
        "obligatorio": False,
    },

    "TOMO / LIBRO": {
        "tipo": "VARCHAR",
        "longitud": 16,
        "obligatorio": False,
    },

    "NO. DE FOLIOS": {
        "tipo": "VARCHAR",
        "longitud": 16,
        "obligatorio": False,
    },

    "OTRO / TIPO OTRO / CANTIDAD": {
        "tipo": "VARCHAR",
        "longitud": 16,
        "obligatorio": False,
    },

    "CONSECUTIVO DE BODEGA": {
        "tipo": "INTEGER",
        "longitud": 16,
        "obligatorio": False,
    },

    "NOTAS / OBSERVACIONES": {
        "tipo": "VARCHAR",
        "longitud": 1024,
        "obligatorio": False,
    },
}


def validar_obligatorio(campo, valor, regla):

    if regla["obligatorio"] and (
        valor is None or str(valor).strip() == ""
    ):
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

            formatos = [
                "%Y-%m-%d",
                "%Y%m%d",
                "%d/%m/%Y",
            ]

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
        return (
            f"El campo {campo} supera "
            f"la longitud máxima permitida ({longitud})."
        )


    return None



def validar_registro_fuid(registro: dict) -> dict:

    errores = []


    datos = registro.get(
        "datos",
        {}
    )


    for campo, regla in CAMPOS_FUID.items():

        valor = datos.get(campo)


        error = validar_obligatorio(
            campo,
            valor,
            regla
        )

        if error:
            errores.append(
                {
                    "campo": campo,
                    "mensaje": error,
                }
            )

            continue


        error = validar_tipo(
            campo,
            valor,
            regla
        )

        if error:
            errores.append(
                {
                    "campo": campo,
                    "mensaje": error,
                }
            )


        error = validar_longitud(
            campo,
            valor,
            regla
        )

        if error:
            errores.append(
                {
                    "campo": campo,
                    "mensaje": error,
                }
            )


    return {
        "ok": len(errores) == 0,
        "fila_excel": registro.get("fila_excel"),
        "errores": errores,
    }