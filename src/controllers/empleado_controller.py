from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from typing import List
from main.database import get_db
from models.empleado import EmpleadoCreate, EmpleadoUpdate, EmpleadoResponse
from services.empleado_service import EmpleadoService

router = APIRouter(prefix="/empleados", tags=["Empleados"])
service = EmpleadoService()

@router.post("/", response_model=EmpleadoResponse, summary="Alta de Empleado")
def crear_empleado(empleado: EmpleadoCreate, db: Session = Depends(get_db)):
    return service.crear_empleado(db, empleado)

@router.get("/", response_model=List[EmpleadoResponse], summary="Listar Empleados")
def listar_empleados(skip: int = 0, limit: int = 100, activos_solo: bool = False, db: Session = Depends(get_db)):
    return service.listar_empleados(db, skip, limit, activos_solo)

@router.get("/{id_empleado}", response_model=EmpleadoResponse, summary="Consultar Empleado")
def obtener_empleado(id_empleado: int, db: Session = Depends(get_db)):
    return service.obtener_empleado(db, id_empleado)

@router.put("/{id_empleado}", response_model=EmpleadoResponse, summary="Modificar Empleado")
def modificar_empleado(id_empleado: int, empleado_update: EmpleadoUpdate, db: Session = Depends(get_db)):
    return service.modificar_empleado(db, id_empleado, empleado_update)

@router.delete("/{id_empleado}", summary="Baja Lógica de Empleado")
def baja_logica_empleado(id_empleado: int, db: Session = Depends(get_db)):
    service.baja_logica(db, id_empleado)
    return {"mensaje": f"Baja lógica procesada con éxito para el ID {id_empleado}"}
