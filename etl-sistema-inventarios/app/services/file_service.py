import shutil
from pathlib import Path

from app.core.config import settings


def listar_archivos_excel() -> list[Path]:
    return sorted(settings.STORAGE_IN.glob("*.xlsx"))


def mover_a_salida(archivo: Path) -> Path:
    destino = settings.STORAGE_OUT / archivo.name

    if destino.exists():
        destino.unlink()

    shutil.move(str(archivo), str(destino))
    return destino


def mover_a_errores(archivo: Path) -> Path:
    destino = settings.STORAGE_ERRORS / archivo.name

    if destino.exists():
        destino.unlink()

    shutil.move(str(archivo), str(destino))
    return destino