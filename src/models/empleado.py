from sqlalchemy import Column, Integer, String, Date
from pydantic import BaseModel
from typing import Optional
from datetime import date
from main.database import Base

# --- SQLAlchemy Model ---
class Empleado(Base):
    __tablename__ = "empleado"
    id_empleado = Column(Integer, primary_key=True, index=True)
    cui = Column(String(13), unique=True, nullable=False)
    primer_nombre = Column(String(50), nullable=False)
    segundo_nombre = Column(String(50))
    primer_apellido = Column(String(50), nullable=False)
    segundo_apellido = Column(String(50))
    fecha_nacimiento = Column(Date, nullable=False)
    fecha_ingreso = Column(Date, nullable=False)
    id_puesto = Column(Integer, nullable=False)
    id_unidad_operativa = Column(Integer, nullable=False)
    estado = Column(String(10), default="ACTIVO", nullable=False)
    fecha_baja = Column(Date)

# --- Pydantic Schemas ---
class EmpleadoBase(BaseModel):
    cui: str
    primer_nombre: str
    segundo_nombre: Optional[str] = None
    primer_apellido: str
    segundo_apellido: Optional[str] = None
    fecha_nacimiento: date
    fecha_ingreso: date
    id_puesto: int
    id_unidad_operativa: int

class EmpleadoCreate(EmpleadoBase):
    pass

class EmpleadoUpdate(BaseModel):
    primer_nombre: Optional[str] = None
    segundo_nombre: Optional[str] = None
    primer_apellido: Optional[str] = None
    segundo_apellido: Optional[str] = None
    id_puesto: Optional[int] = None
    id_unidad_operativa: Optional[int] = None

class EmpleadoResponse(EmpleadoBase):
    id_empleado: int
    estado: str
    fecha_baja: Optional[date] = None

    class Config:
        from_attributes = True
