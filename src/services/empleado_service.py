from sqlalchemy.orm import Session
from fastapi import HTTPException
from repositories.empleado_repository import EmpleadoRepository
from models.empleado import EmpleadoCreate, EmpleadoUpdate

repository = EmpleadoRepository()

class EmpleadoService:
    def crear_empleado(self, db: Session, empleado: EmpleadoCreate):
        if repository.get_by_cui(db, empleado.cui):
            raise HTTPException(status_code=400, detail="El CUI ya está registrado")
        return repository.create(db, empleado)

    def listar_empleados(self, db: Session, skip: int, limit: int, activos_solo: bool):
        return repository.get_all(db, skip, limit, activos_solo)

    def obtener_empleado(self, db: Session, id_empleado: int):
        empleado = repository.get_by_id(db, id_empleado)
        if not empleado:
            raise HTTPException(status_code=404, detail="Empleado no encontrado")
        return empleado

    def modificar_empleado(self, db: Session, id_empleado: int, empleado_update: EmpleadoUpdate):
        db_empleado = self.obtener_empleado(db, id_empleado)
        return repository.update(db, db_empleado, empleado_update)

    def baja_logica(self, db: Session, id_empleado: int):
        db_empleado = self.obtener_empleado(db, id_empleado)
        if db_empleado.estado == "INACTIVO":
            raise HTTPException(status_code=400, detail="El empleado ya está inactivo")
        return repository.delete_logic(db, db_empleado)
