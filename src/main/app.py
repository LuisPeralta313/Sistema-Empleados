from fastapi import FastAPI
from routes.api import router as api_router
from main.database import Base, engine

app = FastAPI(title="Evaluación Técnica - Sistema de Empleados")

@app.get("/health", tags=["Sistema"])
def health():
    return {"status": "ok", "message": "Arquitectura limpia funcionando al 100%"}

app.include_router(api_router)
