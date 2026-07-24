import os
from pathlib import Path


class Settings:
    DATABASE_URL: str = os.getenv("DATABASE_URL", "")
    STORAGE_PATH: Path = Path(os.getenv("STORAGE_PATH", "/storage"))

    @property
    def STORAGE_IN(self) -> Path:
        return self.STORAGE_PATH / "in"

    @property
    def STORAGE_OUT(self) -> Path:
        return self.STORAGE_PATH / "out"

    @property
    def STORAGE_ERRORES(self) -> Path:
        return self.STORAGE_PATH / "errores"


settings = Settings()