from sqlalchemy.orm import Session
from models.empleado import Empleado, EmpleadoCreate, EmpleadoUpdate
from datetime import date

class EmpleadoRepository:
    def get_by_cui(self, db: Session, cui: str):
        return db.query(Empleado).filter(Empleado.cui == cui).first()

    def get_all(self, db: Session, skip: int, limit: int, activos_solo: bool):
        query = db.query(Empleado)
        if activos_solo:
            query = query.filter(Empleado.estado == 'ACTIVO')
        return query.offset(skip).limit(limit).all()

    def get_by_id(self, db: Session, id_empleado: int):
        return db.query(Empleado).filter(Empleado.id_empleado == id_empleado).first()

    def create(self, db: Session, empleado: EmpleadoCreate):
        db_empleado = Empleado(**empleado.model_dump())
        db.add(db_empleado)
        db.commit()
        db.refresh(db_empleado)
        return db_empleado

    def update(self, db: Session, db_empleado: Empleado, empleado_update: EmpleadoUpdate):
        update_data = empleado_update.model_dump(exclude_unset=True)
        for key, value in update_data.items():
            setattr(db_empleado, key, value)
        db.commit()
        db.refresh(db_empleado)
        return db_empleado

    def delete_logic(self, db: Session, db_empleado: Empleado):
        db_empleado.estado = "INACTIVO"
        db_empleado.fecha_baja = date.today()
        db.commit()
        return db_empleado
