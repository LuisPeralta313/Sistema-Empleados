from fastapi import APIRouter
from controllers.empleado_controller import router as empleado_router

router = APIRouter()
router.include_router(empleado_router)
