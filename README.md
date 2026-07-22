# Evaluación Técnica - Sistema de Administración de Empleados

## Descripción del proyecto
Desarrollo de una API RESTful y una base de datos relacional para gestionar la estructura organizacional, catálogos y el ciclo de vida de los empleados de la empresa. El sistema permite realizar operaciones CRUD, maneja altas y bajas lógicas, e incluye la resolución de consultas SQL complejas para el análisis del historial del personal.

## Tecnologías utilizadas
* **Backend:** Python 3, FastAPI, SQLAlchemy (ORM), Pydantic.
* **Base de Datos:** PostgreSQL 16.
* **Contenedores e Infraestructura:** Docker, Docker Compose.
* **Herramientas de Gestión de BD:** pgAdmin 4.
* **Entorno de desarrollo:** Linux (Fedora).

## Requisitos
* Docker
* Docker Compose
* Git

## Instalación
Clonar este repositorio en tu máquina local:
```bash
git clone https://github.com/LuisPeralta313/Sistema-Empleados.git
cd Sistema-Empleados
```
## Configuraciòn
cp .env.example .env

## Ejecuciòn
docker compose up -d --build

Una vez que los contenedores estén corriendo, los servicios estarán disponibles en los siguientes enlaces:

    API (Swagger UI): http://localhost:8000/docs

    pgAdmin 4: http://localhost:5050

    PostgreSQL: localhost:5432
    


## Decisiones
    
-- Se estructuró el código de la API dividiéndolo en capas (controllers, services, repositories, models) para separar responsabilidades, facilitar la escalabilidad y hacer el código más mantenible.

-- el endpoint de eliminación hace un "soft delete", cambiando el estado a INACTIVO y estampando la fecha actual en fecha_baja.
