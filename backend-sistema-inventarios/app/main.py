from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api.v1.endpoints.auth import router as auth_router
from app.api.v1.endpoints.cargas_masivas import router as cargas_masivas_router
from app.api.v1.endpoints.usuarios import router as usuarios_router
from app.api.v1.endpoints.roles import router as roles_router
from app.api.v1.endpoints.oficinas import router as oficinas_router
from app.api.v1.endpoints.catalogos import router as catalogos_router
from app.api.v1.endpoints.inventarios import router as inventarios_router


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
    allow_methods=["GET", "POST", "PUT", "PATCH", "DELETE"],
    allow_headers=["Authorization", "Content-Type"],
)

app.include_router(auth_router)
app.include_router(cargas_masivas_router)
app.include_router(usuarios_router)
app.include_router(roles_router)
app.include_router(oficinas_router)
app.include_router(catalogos_router)
app.include_router(inventarios_router)


@app.get("/health", tags=["Health"])
def health():
    return {
        "service": "backend-api",
        "status": "ok",
    }