-- Estructura organizacional

CREATE TABLE departamento (
    id_departamento     SERIAL PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL UNIQUE,
    activo               BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE subdireccion (
    id_subdireccion     SERIAL PRIMARY KEY,
    nombre_subdireccion VARCHAR(100) NOT NULL,
    id_departamento     INTEGER NOT NULL REFERENCES departamento(id_departamento),
    activo              BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (id_departamento, nombre_subdireccion)
);

CREATE TABLE unidad_funcional (
    id_unidad_funcional     SERIAL PRIMARY KEY,
    nombre_unidad_funcional VARCHAR(100) NOT NULL,
    id_subdireccion         INTEGER NOT NULL REFERENCES subdireccion(id_subdireccion),
    activo                  BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (id_subdireccion, nombre_unidad_funcional)
);

CREATE TABLE unidad_operativa (
    id_unidad_operativa     SERIAL PRIMARY KEY,
    nombre_unidad_operativa VARCHAR(100) NOT NULL,
    id_unidad_funcional     INTEGER NOT NULL REFERENCES unidad_funcional(id_unidad_funcional),
    activo                  BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (id_unidad_funcional, nombre_unidad_operativa)
);

-- Catálogos

CREATE TABLE puesto (
    id_puesto    SERIAL PRIMARY KEY,
    nombre_puesto VARCHAR(100) NOT NULL UNIQUE,
    descripcion  TEXT,
    activo       BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE tipo_contrato (
    id_tipo_contrato     SERIAL PRIMARY KEY,
    nombre_tipo_contrato VARCHAR(50) NOT NULL UNIQUE,
    duracion_meses       INTEGER
);

-- Empleado

CREATE TABLE empleado (
    id_empleado          SERIAL PRIMARY KEY,
    cui                  VARCHAR(13) NOT NULL UNIQUE,
    primer_nombre        VARCHAR(50) NOT NULL,
    segundo_nombre       VARCHAR(50),
    primer_apellido      VARCHAR(50) NOT NULL,
    segundo_apellido     VARCHAR(50),
    fecha_nacimiento     DATE NOT NULL,
    fecha_ingreso        DATE NOT NULL,
    id_puesto            INTEGER NOT NULL REFERENCES puesto(id_puesto),
    id_unidad_operativa  INTEGER NOT NULL REFERENCES unidad_operativa(id_unidad_operativa),
    estado               VARCHAR(10) NOT NULL DEFAULT 'ACTIVO' CHECK (estado IN ('ACTIVO', 'INACTIVO')),
    fecha_baja           DATE,
    CONSTRAINT chk_baja_consistente CHECK (
        (estado = 'INACTIVO' AND fecha_baja IS NOT NULL) OR
        (estado = 'ACTIVO' AND fecha_baja IS NULL)
    )
);

-- Jefe de departamento/Depende del empleado
ALTER TABLE departamento
    ADD COLUMN id_jefe INTEGER REFERENCES empleado(id_empleado);

-- Contrato

CREATE TABLE contrato (
    id_contrato       SERIAL PRIMARY KEY,
    id_empleado       INTEGER NOT NULL REFERENCES empleado(id_empleado),
    id_tipo_contrato  INTEGER NOT NULL REFERENCES tipo_contrato(id_tipo_contrato),
    fecha_inicio      DATE NOT NULL,
    fecha_fin         DATE,
    salario_pactado   NUMERIC(10, 2) NOT NULL CHECK (salario_pactado > 0),
    estado            VARCHAR(15) NOT NULL DEFAULT 'VIGENTE' CHECK (estado IN ('VIGENTE', 'FINALIZADO', 'CANCELADO'))
);

-- Historiales

CREATE TABLE historial_salarios (
    id_historial_salario SERIAL PRIMARY KEY,
    id_empleado          INTEGER NOT NULL REFERENCES empleado(id_empleado),
    id_contrato          INTEGER REFERENCES contrato(id_contrato),
    id_departamento      INTEGER NOT NULL REFERENCES departamento(id_departamento),
    salario              NUMERIC(10, 2) NOT NULL CHECK (salario > 0),
    fecha_efectiva        DATE NOT NULL,
    motivo                VARCHAR(30) NOT NULL CHECK (motivo IN ('INICIAL', 'AJUSTE', 'PROMOCION', 'CORRECCION')),
    creado_en             TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE historial_puestos (
    id_historial_puesto SERIAL PRIMARY KEY,
    id_empleado         INTEGER NOT NULL REFERENCES empleado(id_empleado),
    id_puesto           INTEGER NOT NULL REFERENCES puesto(id_puesto),
    id_departamento     INTEGER NOT NULL REFERENCES departamento(id_departamento),
    fecha_efectiva       DATE NOT NULL,
    motivo               VARCHAR(30) NOT NULL CHECK (motivo IN ('INICIAL', 'PROMOCION', 'TRASLADO', 'REESTRUCTURACION')),
    creado_en            TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE historial_departamentos (
    id_historial_departamento SERIAL PRIMARY KEY,
    id_empleado               INTEGER NOT NULL REFERENCES empleado(id_empleado),
    id_departamento           INTEGER NOT NULL REFERENCES departamento(id_departamento),
    fecha_efectiva              DATE NOT NULL,
    tipo_movimiento             VARCHAR(15) NOT NULL CHECK (tipo_movimiento IN ('ALTA', 'TRASLADO', 'BAJA')),
    creado_en                   TIMESTAMP NOT NULL DEFAULT now()
);

-- Auditoría

CREATE TABLE bitacora_auditoria (
    id_bitacora           SERIAL PRIMARY KEY,
    tabla_afectada        VARCHAR(50) NOT NULL,
    id_registro_afectado  INTEGER NOT NULL,
    accion                VARCHAR(10) NOT NULL CHECK (accion IN ('INSERT', 'UPDATE', 'DELETE')),
    usuario               VARCHAR(100) NOT NULL,
    fecha_hora            TIMESTAMP NOT NULL DEFAULT now(),
    valores_anteriores    JSONB,
    valores_nuevos        JSONB
);

-- Índices sobre FKs usadas (Secciòn 3,4. filtros/joins frecuentes)

CREATE INDEX idx_historial_salarios_empleado ON historial_salarios(id_empleado, fecha_efectiva);
CREATE INDEX idx_historial_puestos_empleado ON historial_puestos(id_empleado, fecha_efectiva);
CREATE INDEX idx_historial_departamentos_empleado ON historial_departamentos(id_empleado, fecha_efectiva);
CREATE INDEX idx_empleado_unidad_operativa ON empleado(id_unidad_operativa);
CREATE INDEX idx_empleado_estado ON empleado(estado);

-- Vista de compatibilidad con el formato de movimientos_empleados pedido en Sección 4

CREATE VIEW movimientos_empleados AS
SELECT
    ROW_NUMBER() OVER (ORDER BY fecha_efectiva) AS id_movimiento,
    id_empleado,
    fecha_efectiva AS fecha_movimiento,
    motivo AS tipo_movimiento,
    salario,
    id_departamento
FROM historial_salarios
UNION ALL
SELECT
    ROW_NUMBER() OVER (ORDER BY fecha_efectiva) + (SELECT COUNT(*) FROM historial_salarios) AS id_movimiento,
    id_empleado,
    fecha_efectiva AS fecha_movimiento,
    tipo_movimiento,
    NULL AS salario,
    id_departamento
FROM historial_departamentos;
