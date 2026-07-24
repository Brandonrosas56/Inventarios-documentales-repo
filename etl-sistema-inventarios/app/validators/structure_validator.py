from pathlib import Path
from openpyxl import load_workbook
from openpyxl.utils.exceptions import InvalidFileException


def validar_estructura_basica(archivo: Path) -> dict:
    if not archivo.exists():
        return {
            "ok": False,
            "mensaje": "El archivo no existe.",
        }

    if archivo.stat().st_size == 0:
        return {
            "ok": False,
            "mensaje": "El archivo está vacío.",
        }

    if archivo.suffix.lower() != ".xlsx":
        return {
            "ok": False,
            "mensaje": "El archivo no tiene extensión .xlsx.",
        }

    try:
        workbook = load_workbook(
            filename=archivo,
            read_only=True,
            data_only=True
        )

    except InvalidFileException:
        return {
            "ok": False,
            "mensaje": "El archivo no es un Excel válido.",
        }

    except Exception as exc:
        return {
            "ok": False,
            "mensaje": f"No se pudo abrir el archivo Excel: {str(exc)}",
        }

    try:
        if not workbook.sheetnames:
            return {
                "ok": False,
                "mensaje": "El archivo no contiene hojas.",
            }

        # El FUID trabaja con la primera hoja
        nombre_hoja = workbook.sheetnames[0]
        sheet = workbook[nombre_hoja]

        filas_con_datos = 0

        for row in sheet.iter_rows(min_row=2, values_only=True):
            if any(cell is not None for cell in row):
                filas_con_datos += 1

        if filas_con_datos == 0:
            return {
                "ok": False,
                "mensaje": f"La hoja '{nombre_hoja}' no contiene registros desde la fila 13.",
            }

        return {
            "ok": True,
            "mensaje": "Estructura básica válida.",
            "hoja_procesada": nombre_hoja,
            "filas_con_datos": filas_con_datos,
        }

    finally:
        workbook.close()