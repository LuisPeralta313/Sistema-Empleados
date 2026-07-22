-- Sección 4: SQL

-- 1. Salario actual de cada empleado
-- Toma el registro de historial_salarios más reciente por fecha_efectiva para cada empleado.

SELECT DISTINCT ON (e.id_empleado)
    e.id_empleado,
    e.primer_nombre || ' ' || e.primer_apellido AS empleado,
    hs.salario AS salario_actual,
    hs.fecha_efectiva
FROM empleado e
JOIN historial_salarios hs ON hs.id_empleado = e.id_empleado
ORDER BY e.id_empleado, hs.fecha_efectiva DESC;

-- 2. Histórico de salarios de un empleado 

SELECT
    hs.fecha_efectiva,
    hs.salario,
    hs.motivo,
    d.nombre_departamento
FROM historial_salarios hs
JOIN departamento d ON d.id_departamento = hs.id_departamento
WHERE hs.id_empleado = 2
ORDER BY hs.fecha_efectiva;

-- 3. Promedio salarial por departamento y mes, solo empleados activos

SELECT
    d.nombre_departamento,
    DATE_TRUNC('month', hs.fecha_efectiva)::date AS mes,
    ROUND(AVG(hs.salario), 2) AS salario_promedio
FROM historial_salarios hs
JOIN departamento d ON d.id_departamento = hs.id_departamento
JOIN empleado e ON e.id_empleado = hs.id_empleado
WHERE e.estado = 'ACTIVO'
GROUP BY d.nombre_departamento, DATE_TRUNC('month', hs.fecha_efectiva)
ORDER BY mes DESC, d.nombre_departamento;

-- 4. Empleados con más de 3 cambios de departamento en los últimos 24 meses

SELECT
    e.id_empleado,
    e.primer_nombre || ' ' || e.primer_apellido AS empleado,
    COUNT(*) AS cambios_departamento
FROM historial_departamentos hd
JOIN empleado e ON e.id_empleado = hd.id_empleado
WHERE hd.tipo_movimiento = 'TRASLADO'
  AND hd.fecha_efectiva >= (CURRENT_DATE - INTERVAL '24 months')
GROUP BY e.id_empleado, e.primer_nombre, e.primer_apellido
HAVING COUNT(*) > 3
ORDER BY cambios_departamento DESC;

-- 5. Forward fill del salario:  COUNT(salario) OVER (...) solo incrementa
-- las filas NULL que siguen comparten grupo con el
-- último valor conocido, y FIRST_VALUE dentro de ese grupo lo propaga hacia adelante.

WITH movimientos_con_grupo AS (
    SELECT
        id_empleado,
        fecha_movimiento,
        tipo_movimiento,
        salario,
        COUNT(salario) OVER (PARTITION BY id_empleado ORDER BY fecha_movimiento) AS grupo_relleno
    FROM movimientos_empleados
)
SELECT
    id_empleado,
    fecha_movimiento,
    tipo_movimiento,
    salario AS salario_original,
    FIRST_VALUE(salario) OVER (PARTITION BY id_empleado, grupo_relleno ORDER BY fecha_movimiento) AS salario_forward_fill
FROM movimientos_con_grupo
ORDER BY id_empleado, fecha_movimiento;

-- Sección 5: Diseño de Base de Datos

-- 1. Empleados activos con los salarios más altos

WITH salario_actual AS (
    SELECT DISTINCT ON (e.id_empleado)
        e.id_empleado, e.primer_nombre || ' ' || e.primer_apellido AS empleado, hs.salario
    FROM empleado e
    JOIN historial_salarios hs ON hs.id_empleado = e.id_empleado
    WHERE e.estado = 'ACTIVO'
    ORDER BY e.id_empleado, hs.fecha_efectiva DESC
)
SELECT * FROM salario_actual ORDER BY salario DESC;

-- 2. Listado de empleados ordenado por apellidos DESC, nombres ASC

SELECT id_empleado, primer_apellido, segundo_apellido, primer_nombre, segundo_nombre
FROM empleado
ORDER BY primer_apellido DESC, primer_nombre ASC;

-- 3. Listado de empleados por departamento

SELECT
    d.nombre_departamento,
    e.id_empleado,
    e.primer_nombre || ' ' || e.primer_apellido AS empleado,
    e.estado
FROM empleado e
JOIN unidad_operativa uo ON uo.id_unidad_operativa = e.id_unidad_operativa
JOIN unidad_funcional uf ON uf.id_unidad_funcional = uo.id_unidad_funcional
JOIN subdireccion s ON s.id_subdireccion = uf.id_subdireccion
JOIN departamento d ON d.id_departamento = s.id_departamento
ORDER BY d.nombre_departamento, e.primer_apellido;

-- 4. Promedio salarial de los últimos doce meses para los empleados con menor salario actual


WITH salario_actual AS (
    SELECT DISTINCT ON (e.id_empleado) e.id_empleado, hs.salario
    FROM empleado e
    JOIN historial_salarios hs ON hs.id_empleado = e.id_empleado
    WHERE e.estado = 'ACTIVO'
    ORDER BY e.id_empleado, hs.fecha_efectiva DESC
),
menores AS (
    SELECT id_empleado FROM salario_actual ORDER BY salario ASC LIMIT 5
)
SELECT
    e.id_empleado,
    e.primer_nombre || ' ' || e.primer_apellido AS empleado,
    ROUND(AVG(hs.salario), 2) AS promedio_ultimos_12_meses
FROM historial_salarios hs
JOIN empleado e ON e.id_empleado = hs.id_empleado
WHERE hs.id_empleado IN (SELECT id_empleado FROM menores)
  AND hs.fecha_efectiva >= (CURRENT_DATE - INTERVAL '12 months')
GROUP BY e.id_empleado, e.primer_nombre, e.primer_apellido
ORDER BY promedio_ultimos_12_meses;

-- 5. Departamento, jefe del departamento y empleados pertenecientes

SELECT
    d.nombre_departamento,
    jefe.primer_nombre || ' ' || jefe.primer_apellido AS jefe_departamento,
    e.id_empleado,
    e.primer_nombre || ' ' || e.primer_apellido AS empleado
FROM departamento d
LEFT JOIN empleado jefe ON jefe.id_empleado = d.id_jefe
JOIN subdireccion s ON s.id_departamento = d.id_departamento
JOIN unidad_funcional uf ON uf.id_subdireccion = s.id_subdireccion
JOIN unidad_operativa uo ON uo.id_unidad_funcional = uf.id_unidad_funcional
JOIN empleado e ON e.id_unidad_operativa = uo.id_unidad_operativa
ORDER BY d.nombre_departamento, e.primer_apellido;
