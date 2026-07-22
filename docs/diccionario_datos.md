# Diccionario de Datos

## departamento
Nivel más alto de la estructura organizacional.

| id_departamento | SERIAL | PK | — | Identificador del departamento |
| nombre_departamento | VARCHAR(100) | — | NOT NULL, UNIQUE | Nombre del departamento |
| id_jefe | INTEGER | FK → empleado | NULL permitido | Empleado que dirige el departamento |
| activo | BOOLEAN | — | NOT NULL, DEFAULT TRUE | Indica si el departamento sigue vigente |

## subdireccion
Subdivisión de un departamento.

| id_subdireccion | SERIAL | PK | — | Identificador de la subdirección |
| nombre_subdireccion | VARCHAR(100) | — | NOT NULL | Nombre de la subdirección |
| id_departamento | INTEGER | FK → departamento | NOT NULL | Departamento al que pertenece |
| activo | BOOLEAN | — | NOT NULL, DEFAULT TRUE | Vigencia |

## unidad_funcional
Subdivisión de una subdirección.

| id_unidad_funcional | SERIAL | PK | — | Identificador de la unidad funcional |
| nombre_unidad_funcional | VARCHAR(100) | — | NOT NULL | Nombre de la unidad funcional |
| id_subdireccion | INTEGER | FK → subdireccion | NOT NULL | Subdirección a la que pertenece |
| activo | BOOLEAN | — | NOT NULL, DEFAULT TRUE | Vigencia |

## unidad_operativa
Unidad más granular; nivel al que se asigna cada empleado.

| id_unidad_operativa | SERIAL | PK | — | Identificador de la unidad operativa |
| nombre_unidad_operativa | VARCHAR(100) | — | NOT NULL | Nombre de la unidad operativa |
| id_unidad_funcional | INTEGER | FK → unidad_funcional | NOT NULL | Unidad funcional a la que pertenece |
| activo | BOOLEAN | — | NOT NULL, DEFAULT TRUE | Vigencia |

## puesto
Catálogo de puestos de trabajo.

| id_puesto | SERIAL | PK | — | Identificador del puesto |
| nombre_puesto | VARCHAR(100) | — | NOT NULL, UNIQUE | Nombre del puesto |
| descripcion | TEXT | — | NULL permitido | Descripción funcional del puesto |
| activo | BOOLEAN | — | NOT NULL, DEFAULT TRUE | Vigencia |

## tipo_contrato
Catálogo de tipos de contrato.

| id_tipo_contrato | SERIAL | PK | — | Identificador del tipo de contrato |
| nombre_tipo_contrato | VARCHAR(50) | — | NOT NULL, UNIQUE | Ej. Indefinido, Temporal |
| duracion_meses | INTEGER | — | NULL = indefinido | Duración estándar del tipo de contrato |

## empleado


| id_empleado | SERIAL | PK | — | Identificador del empleado |
| cui | VARCHAR(13) | — | NOT NULL, UNIQUE | CUI guatemalteco |
| primer_nombre | VARCHAR(50) | — | NOT NULL | Primer nombre |
| segundo_nombre | VARCHAR(50) | — | NULL permitido | Segundo nombre |
| primer_apellido | VARCHAR(50) | — | NOT NULL | Primer apellido |
| segundo_apellido | VARCHAR(50) | — | NULL permitido | Segundo apellido |
| fecha_nacimiento | DATE | — | NOT NULL | Fecha de nacimiento |
| fecha_ingreso | DATE | — | NOT NULL | Fecha de ingreso a la institución |
| id_puesto | INTEGER | FK → puesto | NOT NULL | Puesto actual |
| id_unidad_operativa | INTEGER | FK → unidad_operativa | NOT NULL | Asignación organizacional actual |
| estado | VARCHAR(10) | — | NOT NULL, CHECK IN (ACTIVO, INACTIVO) | Estado del empleado (baja lógica) |
| fecha_baja | DATE | — | NULL si ACTIVO, requerido si INACTIVO | Fecha de baja |

## contrato


| id_contrato | SERIAL | PK | — | Identificador del contrato |
| id_empleado | INTEGER | FK → empleado | NOT NULL | Empleado contratado |
| id_tipo_contrato | INTEGER | FK → tipo_contrato | NOT NULL | Tipo de contrato aplicado |
| fecha_inicio | DATE | — | NOT NULL | Inicio de vigencia |
| fecha_fin | DATE | — | NULL permitido | Fin de vigencia (si aplica) |
| salario_pactado | NUMERIC(10,2) | — | NOT NULL, > 0 | Salario acordado en el contrato |
| estado | VARCHAR(15) | — | NOT NULL, CHECK IN (VIGENTE, FINALIZADO, CANCELADO) | Estado del contrato |

## historial_salarios


| id_historial_salario | SERIAL | PK | — | Identificador del registro |
| id_empleado | INTEGER | FK → empleado | NOT NULL | Empleado afectado |
| id_contrato | INTEGER | FK → contrato | NULL permitido | Contrato relacionado al cambio |
| id_departamento | INTEGER | FK → departamento | NOT NULL | Departamento del empleado al momento del cambio |
| salario | NUMERIC(10,2) | — | NOT NULL, > 0 | Nuevo salario vigente desde fecha_efectiva |
| fecha_efectiva | DATE | — | NOT NULL | Fecha desde la que aplica el salario |
| motivo | VARCHAR(30) | — | CHECK IN (INICIAL, AJUSTE, PROMOCION, CORRECCION) | Motivo del cambio |
| creado_en | TIMESTAMP | — | NOT NULL, DEFAULT now() | Marca de auditoría del registro |

## historial_puestos


| id_historial_puesto | SERIAL | PK | — | Identificador del registro |
| id_empleado | INTEGER | FK → empleado | NOT NULL | Empleado afectado |
| id_puesto | INTEGER | FK → puesto | NOT NULL | Puesto asignado desde fecha_efectiva |
| id_departamento | INTEGER | FK → departamento | NOT NULL | Departamento del empleado al momento del cambio |
| fecha_efectiva | DATE | — | NOT NULL | Fecha desde la que aplica el puesto |
| motivo | VARCHAR(30) | — | CHECK IN (INICIAL, PROMOCION, TRASLADO, REESTRUCTURACION) | Motivo del cambio |
| creado_en | TIMESTAMP | — | NOT NULL, DEFAULT now() | Marca de auditoría del registro |

## historial_departamentos

| id_historial_departamento | SERIAL | PK | — | Identificador del registro |
| id_empleado | INTEGER | FK → empleado | NOT NULL | Empleado afectado |
| id_departamento | INTEGER | FK → departamento | NOT NULL | Departamento asignado desde fecha_efectiva |
| fecha_efectiva | DATE | — | NOT NULL | Fecha desde la que aplica la asignación |
| tipo_movimiento | VARCHAR(15) | — | CHECK IN (ALTA, TRASLADO, BAJA) | Tipo de movimiento departamental |
| creado_en | TIMESTAMP | — | NOT NULL, DEFAULT now() | Marca de auditoría del registro |

## bitacora_auditoria
Tabla genérica de auditoría, aplicable a cualquier tabla del modelo.

| id_bitacora | SERIAL | PK | — | Identificador del registro de auditoría |
| tabla_afectada | VARCHAR(50) | — | NOT NULL | Nombre de la tabla modificada |
| id_registro_afectado | INTEGER | — | NOT NULL | PK del registro modificado en esa tabla |
| accion | VARCHAR(10) | — | CHECK IN (INSERT, UPDATE, DELETE) | Tipo de operación |
| usuario | VARCHAR(100) | — | NOT NULL | Usuario o proceso que ejecutó la acción |
| fecha_hora | TIMESTAMP | — | NOT NULL, DEFAULT now() | Momento de la operación |
| valores_anteriores | JSONB | — | NULL permitido | Estado del registro antes del cambio |
| valores_nuevos | JSONB | — | NULL permitido | Estado del registro después del cambio |
