import os
from pathlib import Path


class Settings:
    STORAGE_PATH: Path = Path(os.getenv("STORAGE_PATH", "/storage"))
    DATABASE_URL: str = os.getenv("DATABASE_URL", "")

    @property
    def STORAGE_IN(self) -> Path:
        return self.STORAGE_PATH / "in"

    @property
    def STORAGE_OUT(self) -> Path:
        return self.STORAGE_PATH / "out"

    @property
    def STORAGE_ERRORS(self) -> Path:
        return self.STORAGE_PATH / "errores"


# ==================================================
# Configuración estructura archivo FUID
# ==================================================

FUID_HOJA_PRINCIPAL = 0

FUID_FILA_ENCABEZADOS = 1

FUID_FILA_DATOS = 2


settings = Settings()