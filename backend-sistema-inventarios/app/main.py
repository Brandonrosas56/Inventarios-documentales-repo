from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.v1.endpoints.cargas_masivas import router as cargas_masivas_router


app = FastAPI(
    title="Sistema Inventarios API",
    version="0.1.0",
    description="Backend del sistema de Inventarios Documentales FUID ESAP",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:4200",
        "http://127.0.0.1:4200",
    ],
    allow_credentials=True,
    allow_methods=["GET", "POST", "PUT", "DELETE"],
    allow_headers=["Authorization", "Content-Type"],
)

app.include_router(cargas_masivas_router)


@app.get("/health", tags=["Health"])
def health():
    return {
        "service": "backend-api",
        "status": "ok",
    }