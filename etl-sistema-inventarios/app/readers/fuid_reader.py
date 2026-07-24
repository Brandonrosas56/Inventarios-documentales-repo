from pathlib import Path

from openpyxl import load_workbook

from app.core.config import (
    FUID_FILA_ENCABEZADOS,
    FUID_FILA_DATOS,
    FUID_HOJA_PRINCIPAL,
)


def _limpiar_valor(valor):
    if isinstance(valor, str):
        valor = valor.strip()

    return valor


def _normalizar_encabezado(valor):
    if valor is None:
        return ""

    return str(valor).strip().upper()


def leer_fuid(archivo: Path):

    if not archivo.exists():
        raise FileNotFoundError(
            f"El archivo no existe: {archivo}"
        )


    workbook = load_workbook(
        filename=archivo,
        read_only=True,
        data_only=True,
    )


    try:

        if not workbook.sheetnames:
            raise ValueError(
                "El archivo no contiene hojas."
            )


        nombre_hoja = workbook.sheetnames[
            FUID_HOJA_PRINCIPAL
        ]

        sheet = workbook[nombre_hoja]


        encabezados = {}


        for columna in range(1, sheet.max_column + 1):

            valor = sheet.cell(
                row=FUID_FILA_ENCABEZADOS,
                column=columna
            ).value


            nombre = _normalizar_encabezado(valor)


            if nombre:
                encabezados[nombre] = columna


        if not encabezados:
            raise ValueError(
                "No se encontraron encabezados."
            )


        for fila in range(
            FUID_FILA_DATOS,
            sheet.max_row + 1
        ):

            registro = {}

            tiene_datos = False


            for nombre, columna in encabezados.items():

                valor = _limpiar_valor(
                    sheet.cell(
                        row=fila,
                        column=columna
                    ).value
                )


                if valor is not None:
                    tiene_datos = True


                registro[nombre] = valor


            if not tiene_datos:
                continue


            yield {
                "fila_excel": fila,
                "datos": registro,
            }


    finally:
        workbook.close()