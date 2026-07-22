-- Catálogos organizacionales

INSERT INTO departamento (nombre_departamento) VALUES
('Recursos Humanos'),
('Tecnología'),
('Finanzas'),
('Operaciones'),
('Comercial');

INSERT INTO subdireccion (nombre_subdireccion, id_departamento) VALUES
('Subdirección de Recursos Humanos', 1),
('Subdirección de Tecnología', 2),
('Subdirección de Finanzas', 3),
('Subdirección de Operaciones', 4),
('Subdirección Comercial', 5);

INSERT INTO unidad_funcional (nombre_unidad_funcional, id_subdireccion) VALUES
('Gestión del Talento', 1),
('Desarrollo de Software', 2),
('Contabilidad', 3),
('Logística', 4),
('Ventas', 5);

-- 2 unidades operativas por unidad funcional
INSERT INTO unidad_operativa (nombre_unidad_operativa, id_unidad_funcional) VALUES
('Reclutamiento', 1), ('Nómina', 1),
('Backend', 2), ('Infraestructura', 2),
('Cuentas por Pagar', 3), ('Tesorería', 3),
('Bodega', 4), ('Distribución', 4),
('Ventas Corporativas', 5), ('Atención al Cliente', 5);

INSERT INTO puesto (nombre_puesto, descripcion) VALUES
('Practicante', 'Realiza práctica profesional'),
('Auxiliar', 'Apoya tareas operativas básicas'),
('Asistente', 'Apoya labores administrativas'),
('Analista', 'Ejecuta tareas operativas del área'),
('Especialista', 'Aporta conocimiento técnico especializado'),
('Coordinador', 'Coordina actividades de un equipo'),
('Supervisor', 'Supervisa operaciones diarias'),
('Jefe de Área', 'Lidera una unidad operativa'),
('Gerente', 'Dirige un departamento o área'),
('Director', 'Dirige a nivel estratégico');

INSERT INTO tipo_contrato (nombre_tipo_contrato, duracion_meses) VALUES
('Indefinido', NULL),
('Temporal', 12),
('Por Obra', 6),
('Prácticas', 3);

-- 30 registros generados por listas de nombres/apellidos
WITH nombres AS (
    SELECT unnest(ARRAY[
        'Luis','María','Carlos','Ana','José','Gabriela','Miguel','Andrea','Fernando','Paola',
        'Roberto','Daniela','Diego','Valeria','Jorge','Cristina','Pedro','Lucía','Ricardo','Karla',
        'Manuel','Silvia','Óscar','Patricia','Alejandro','Marta','Eduardo','Rocío','Francisco','Claudia'
    ]) AS primer_nombre,
    unnest(ARRAY[
        'Pérez','González','Rodríguez','López','Martínez','Hernández','García','Sánchez','Ramírez','Torres',
        'Flores','Rivera','Gómez','Díaz','Reyes','Morales','Cruz','Ortiz','Gutiérrez','Chávez',
        'Ramos','Vargas','Castillo','Jiménez','Romero','Álvarez','Mendoza','Ruiz','Aguilar','Medina'
    ]) AS primer_apellido,
    generate_series(1, 30) AS n
)
INSERT INTO empleado (cui, primer_nombre, primer_apellido, fecha_nacimiento, fecha_ingreso, id_puesto, id_unidad_operativa, estado, fecha_baja)
SELECT
    '25' || lpad(n::text, 11, '0'),
    primer_nombre,
    primer_apellido,
    DATE '1975-01-01' + ((n * 137) || ' days')::interval,
    DATE '2019-02-01' + ((n * 61) || ' days')::interval,
    1 + (n % 10),
    1 + (n % 10),
    CASE WHEN n IN (7, 15, 23) THEN 'INACTIVO' ELSE 'ACTIVO' END,
    CASE WHEN n IN (7, 15, 23) THEN DATE '2025-06-15' + (n || ' days')::interval ELSE NULL END
FROM nombres;

-- Contratos: uno vigente por empleado, salario base según nivel del puesto

INSERT INTO contrato (id_empleado, id_tipo_contrato, fecha_inicio, fecha_fin, salario_pactado, estado)
SELECT
    e.id_empleado,
    1 + (e.id_empleado % 4),
    e.fecha_ingreso,
    NULL,
    3000 + (e.id_puesto * 850),
    CASE WHEN e.estado = 'INACTIVO' THEN 'FINALIZADO' ELSE 'VIGENTE' END
FROM empleado e;

-- Historial de departamentos: alta de cada empleado en su departamento actual

INSERT INTO historial_departamentos (id_empleado, id_departamento, fecha_efectiva, tipo_movimiento)
SELECT
    e.id_empleado,
    CEIL(e.id_unidad_operativa / 2.0)::int,
    e.fecha_ingreso,
    'ALTA'
FROM empleado e;

-- Traslados adicionales para varios empleados (movimiento real entre departamentos)
INSERT INTO historial_departamentos (id_empleado, id_departamento, fecha_efectiva, tipo_movimiento) VALUES
(3, 2, '2023-03-01', 'TRASLADO'),
(3, 4, '2024-01-15', 'TRASLADO'),
(9, 1, '2023-06-10', 'TRASLADO'),
(9, 5, '2024-09-01', 'TRASLADO'),
(18, 3, '2024-02-20', 'TRASLADO');



INSERT INTO historial_departamentos (id_empleado, id_departamento, fecha_efectiva, tipo_movimiento) VALUES
(5, 2, '2024-11-01', 'TRASLADO'),
(5, 4, '2025-02-01', 'TRASLADO'),
(5, 1, '2025-05-01', 'TRASLADO'),
(5, 3, '2025-09-01', 'TRASLADO');

-- Baja en historial para los empleados dados de baja
INSERT INTO historial_departamentos (id_empleado, id_departamento, fecha_efectiva, tipo_movimiento)
SELECT id_empleado, CEIL(id_unidad_operativa / 2.0)::int, fecha_baja, 'BAJA'
FROM empleado
WHERE estado = 'INACTIVO';

-- Historial de puestos: alta de cada empleado en su puesto actual

INSERT INTO historial_puestos (id_empleado, id_puesto, id_departamento, fecha_efectiva, motivo)
SELECT
    e.id_empleado,
    e.id_puesto,
    CEIL(e.id_unidad_operativa / 2.0)::int,
    e.fecha_ingreso,
    'INICIAL'
FROM empleado e;

-- Promociones para algunos empleados
INSERT INTO historial_puestos (id_empleado, id_puesto, id_departamento, fecha_efectiva, motivo) VALUES
(2, 6, 2, '2023-07-01', 'PROMOCION'),
(6, 7, 4, '2024-03-15', 'PROMOCION'),
(11, 8, 1, '2024-08-01', 'PROMOCION'),
(20, 5, 1, '2025-01-10', 'PROMOCION');

-- Historial de salarios: salario inicial de cada empleado

INSERT INTO historial_salarios (id_empleado, id_departamento, salario, fecha_efectiva, motivo)
SELECT
    e.id_empleado,
    CEIL(e.id_unidad_operativa / 2.0)::int,
    3000 + (e.id_puesto * 850),
    e.fecha_ingreso,
    'INICIAL'
FROM empleado e;

-- Ajustes y aumentos posteriores para varios empleados, incluyendo meses recientes

INSERT INTO historial_salarios (id_empleado, id_departamento, salario, fecha_efectiva, motivo) VALUES
(2, 2, 8500, '2023-07-01', 'PROMOCION'),
(2, 2, 9200, '2025-06-01', 'AJUSTE'),
(6, 4, 9950, '2024-03-15', 'PROMOCION'),
(6, 4, 10500, '2025-05-01', 'AJUSTE'),
(11, 1, 10200, '2024-08-01', 'PROMOCION'),
(11, 1, 10800, '2025-07-01', 'AJUSTE'),
(20, 1, 6600, '2025-01-10', 'PROMOCION'),
(20, 1, 7100, '2025-07-01', 'AJUSTE'),
(4, 3, 4900, '2025-04-01', 'AJUSTE'),
(8, 5, 5300, '2025-06-01', 'AJUSTE'),
(13, 2, 5750, '2025-06-01', 'AJUSTE'),
(25, 3, 6100, '2025-07-01', 'AJUSTE'),
(10, 1, 3950, '2025-09-01', 'AJUSTE'),
(30, 1, 3950, '2025-10-01', 'AJUSTE'),
(21, 1, 4800, '2025-08-01', 'AJUSTE'),
(1, 1, 4800, '2026-02-01', 'AJUSTE');

-- Jefaturas de departamento 

UPDATE departamento SET id_jefe = 11 WHERE id_departamento = 1;
UPDATE departamento SET id_jefe = 2 WHERE id_departamento = 2;
UPDATE departamento SET id_jefe = 4 WHERE id_departamento = 3;
UPDATE departamento SET id_jefe = 6 WHERE id_departamento = 4;
UPDATE departamento SET id_jefe = 9 WHERE id_departamento = 5;

-- Bitácora de auditoría: ejemplo de bajas registradas

INSERT INTO bitacora_auditoria (tabla_afectada, id_registro_afectado, accion, usuario, valores_anteriores, valores_nuevos)
SELECT
    'empleado',
    id_empleado,
    'UPDATE',
    'sistema',
    jsonb_build_object('estado', 'ACTIVO', 'fecha_baja', NULL),
    jsonb_build_object('estado', 'INACTIVO', 'fecha_baja', fecha_baja)
FROM empleado
WHERE estado = 'INACTIVO';
