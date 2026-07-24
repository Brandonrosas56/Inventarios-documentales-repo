import time

from app.processors.fuid_processor import procesar_archivo_fuid
from app.services.file_service import listar_archivos_excel


def main():
    print("[ETL] backend-etl iniciado correctamente", flush=True)

    while True:
        archivos = listar_archivos_excel()

        if not archivos:
            print("[ETL] Esperando archivos en /storage/in...", flush=True)

        for archivo in archivos:
            procesar_archivo_fuid(archivo)

        time.sleep(10)


if __name__ == "__main__":
    main()