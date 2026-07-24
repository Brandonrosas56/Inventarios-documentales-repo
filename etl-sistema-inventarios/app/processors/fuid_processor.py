from pathlib import Path

from app.services.file_service import (
    mover_a_errores,
    mover_a_salida,
)

from app.validators.structure_validator import (
    validar_estructura_basica,
)

from app.validators.fuid_validator import (
    validar_registro_fuid,
)

from app.readers.fuid_reader import leer_fuid


def procesar_archivo_fuid(archivo: Path) -> None:

    print(
        f"[ETL] Procesando archivo: {archivo.name}",
        flush=True,
    )

    try:

        resultado_estructura = validar_estructura_basica(
            archivo
        )


        if not resultado_estructura["ok"]:

            destino = mover_a_errores(archivo)

            print(
                f"[ETL] Archivo rechazado: {archivo.name}. "
                f"Motivo: {resultado_estructura['mensaje']}. "
                f"Movido a: {destino}",
                flush=True,
            )

            return


        total_registros = 0
        registros_correctos = 0
        registros_error = 0


        for registro in leer_fuid(archivo):

            total_registros += 1


            resultado_validacion = validar_registro_fuid(
                registro
            )


            if not resultado_validacion["ok"]:

                registros_error += 1


                print(
                    f"[ETL] Error fila {resultado_validacion['fila_excel']}: "
                    f"{resultado_validacion['errores']}",
                    flush=True,
                )

                continue


            registros_correctos += 1



        destino = mover_a_salida(archivo)


        print(
            f"[ETL] Archivo procesado correctamente: {archivo.name}. "
            f"Total registros: {total_registros}. "
            f"Correctos: {registros_correctos}. "
            f"Errores: {registros_error}. "
            f"Movido a: {destino}",
            flush=True,
        )


    except Exception as exc:

        destino = mover_a_errores(archivo)

        print(
            f"[ETL] Error inesperado procesando {archivo.name}: {exc}. "
            f"Movido a: {destino}",
            flush=True,
        )