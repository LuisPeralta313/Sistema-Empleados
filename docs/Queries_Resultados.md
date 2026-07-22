 id_empleado |      empleado      | salario_actual | fecha_efectiva 
-------------+--------------------+----------------+----------------
           1 | Luis Pérez         |        4700.00 | 2019-04-03
           2 | María González     |        9200.00 | 2025-06-01
           3 | Carlos Rodríguez   |        6400.00 | 2019-08-03
           4 | Ana López          |        4900.00 | 2025-04-01
           5 | José Martínez      |        8100.00 | 2019-12-03
           6 | Gabriela Hernández |       10500.00 | 2025-05-01
           7 | Miguel García      |        9800.00 | 2020-04-03
           8 | Andrea Sánchez     |        5300.00 | 2025-06-01
           9 | Fernando Ramírez   |       11500.00 | 2020-08-03
          10 | Paola Torres       |        3850.00 | 2020-10-03
          11 | Roberto Flores     |       10800.00 | 2025-07-01
          12 | Daniela Rivera     |        5550.00 | 2021-02-02
          13 | Diego Gómez        |        5750.00 | 2025-06-01
          14 | Valeria Díaz       |        7250.00 | 2021-06-04
          15 | Jorge Reyes        |        8100.00 | 2021-08-04
          16 | Cristina Morales   |        8950.00 | 2021-10-04
          17 | Pedro Cruz         |        9800.00 | 2021-12-04
          18 | Lucía Ortiz        |       10650.00 | 2022-02-03
          19 | Ricardo Gutiérrez  |       11500.00 | 2022-04-05
          20 | Karla Chávez       |        7100.00 | 2025-07-01
          21 | Manuel Ramos       |        4700.00 | 2022-08-05
          22 | Silvia Vargas      |        5550.00 | 2022-10-05
          23 | Óscar Castillo     |        6400.00 | 2022-12-05
          24 | Patricia Jiménez   |        7250.00 | 2023-02-04
          25 | Alejandro Romero   |        6100.00 | 2025-07-01
          26 | Marta Álvarez      |        8950.00 | 2023-06-06
          27 | Eduardo Mendoza    |        9800.00 | 2023-08-06
          28 | Rocío Ruiz         |       10650.00 | 2023-10-06
          29 | Francisco Aguilar  |       11500.00 | 2023-12-06
          30 | Claudia Medina     |        3850.00 | 2024-02-05
(30 rows)

 fecha_efectiva | salario |  motivo   | nombre_departamento 
----------------+---------+-----------+---------------------
 2019-06-03     | 5550.00 | INICIAL   | Tecnología
 2023-07-01     | 8500.00 | PROMOCION | Tecnología
 2025-06-01     | 9200.00 | AJUSTE    | Tecnología
(3 rows)

 nombre_departamento |    mes     | salario_promedio 
---------------------+------------+------------------
 Finanzas            | 2025-07-01 |          6100.00
 Recursos Humanos    | 2025-07-01 |          8950.00
 Comercial           | 2025-06-01 |          5300.00
 Tecnología          | 2025-06-01 |          7475.00
 Operaciones         | 2025-05-01 |         10500.00
 Finanzas            | 2025-04-01 |          4900.00
 Recursos Humanos    | 2025-01-01 |          6600.00
 Recursos Humanos    | 2024-08-01 |         10200.00
 Operaciones         | 2024-03-01 |          9950.00
 Recursos Humanos    | 2024-02-01 |          3850.00
 Comercial           | 2023-12-01 |         11500.00
 Comercial           | 2023-10-01 |         10650.00
 Operaciones         | 2023-08-01 |          9800.00
 Tecnología          | 2023-07-01 |          8500.00
 Operaciones         | 2023-06-01 |          8950.00
 Finanzas            | 2023-04-01 |          8100.00
 Finanzas            | 2023-02-01 |          7250.00
 Tecnología          | 2022-10-01 |          5550.00
 Recursos Humanos    | 2022-08-01 |          4700.00
 Recursos Humanos    | 2022-06-01 |          3850.00
 Comercial           | 2022-04-01 |         11500.00
 Comercial           | 2022-02-01 |         10650.00
 Operaciones         | 2021-12-01 |          9800.00
 Operaciones         | 2021-10-01 |          8950.00
 Finanzas            | 2021-06-01 |          7250.00
 Tecnología          | 2021-04-01 |          6400.00
 Tecnología          | 2021-02-01 |          5550.00
 Recursos Humanos    | 2020-12-01 |          4700.00
 Recursos Humanos    | 2020-10-01 |          3850.00
 Comercial           | 2020-08-01 |         11500.00
 Comercial           | 2020-06-01 |         10650.00
 Operaciones         | 2020-02-01 |          8950.00
 Finanzas            | 2019-12-01 |          8100.00
 Finanzas            | 2019-10-01 |          7250.00
 Tecnología          | 2019-08-01 |          6400.00
 Tecnología          | 2019-06-01 |          5550.00
 Recursos Humanos    | 2019-04-01 |          4700.00
(37 rows)

 id_empleado |   empleado    | cambios_departamento 
-------------+---------------+----------------------
           5 | José Martínez |                    4
(1 row)

 id_empleado | fecha_movimiento | tipo_movimiento | salario_original | salario_forward_fill 
-------------+------------------+-----------------+------------------+----------------------
           1 | 2019-04-03       | INICIAL         |          4700.00 |              4700.00
           1 | 2019-04-03       | ALTA            |                  |              4700.00
           2 | 2019-06-03       | INICIAL         |          5550.00 |              5550.00
           2 | 2019-06-03       | ALTA            |                  |              5550.00
           2 | 2023-07-01       | PROMOCION       |          8500.00 |              8500.00
           2 | 2025-06-01       | AJUSTE          |          9200.00 |              9200.00
           3 | 2019-08-03       | ALTA            |                  |                     
           3 | 2019-08-03       | INICIAL         |          6400.00 |                     
           3 | 2023-03-01       | TRASLADO        |                  |                     
           3 | 2024-01-15       | TRASLADO        |                  |                     
           4 | 2019-10-03       | INICIAL         |          7250.00 |              7250.00
           4 | 2019-10-03       | ALTA            |                  |              7250.00
           4 | 2025-04-01       | AJUSTE          |          4900.00 |              4900.00
           5 | 2019-12-03       | INICIAL         |          8100.00 |              8100.00
           5 | 2019-12-03       | ALTA            |                  |              8100.00
           5 | 2024-11-01       | TRASLADO        |                  |              8100.00
           5 | 2025-02-01       | TRASLADO        |                  |              8100.00
           5 | 2025-05-01       | TRASLADO        |                  |              8100.00
           5 | 2025-09-01       | TRASLADO        |                  |              8100.00
           6 | 2020-02-02       | INICIAL         |          8950.00 |              8950.00
           6 | 2020-02-02       | ALTA            |                  |              8950.00
           6 | 2024-03-15       | PROMOCION       |          9950.00 |              9950.00
           6 | 2025-05-01       | AJUSTE          |         10500.00 |             10500.00
           7 | 2020-04-03       | INICIAL         |          9800.00 |              9800.00
           7 | 2020-04-03       | ALTA            |                  |              9800.00
           7 | 2025-06-22       | BAJA            |                  |              9800.00
           8 | 2020-06-03       | INICIAL         |         10650.00 |             10650.00
           8 | 2020-06-03       | ALTA            |                  |             10650.00
           8 | 2025-06-01       | AJUSTE          |          5300.00 |              5300.00
           9 | 2020-08-03       | ALTA            |                  |                     
           9 | 2020-08-03       | INICIAL         |         11500.00 |                     
           9 | 2023-06-10       | TRASLADO        |                  |                     
           9 | 2024-09-01       | TRASLADO        |                  |                     
          10 | 2020-10-03       | ALTA            |                  |                     
          10 | 2020-10-03       | INICIAL         |          3850.00 |                     
          11 | 2020-12-03       | INICIAL         |          4700.00 |              4700.00
          11 | 2020-12-03       | ALTA            |                  |              4700.00
          11 | 2024-08-01       | PROMOCION       |         10200.00 |             10200.00
          11 | 2025-07-01       | AJUSTE          |         10800.00 |             10800.00
          12 | 2021-02-02       | INICIAL         |          5550.00 |              5550.00
          12 | 2021-02-02       | ALTA            |                  |              5550.00
          13 | 2021-04-04       | ALTA            |                  |                     
          13 | 2021-04-04       | INICIAL         |          6400.00 |                     
          13 | 2025-06-01       | AJUSTE          |          5750.00 |              5750.00
          14 | 2021-06-04       | INICIAL         |          7250.00 |              7250.00
          14 | 2021-06-04       | ALTA            |                  |              7250.00
          15 | 2021-08-04       | ALTA            |                  |                     
          15 | 2021-08-04       | INICIAL         |          8100.00 |                     
          15 | 2025-06-30       | BAJA            |                  |                     
          16 | 2021-10-04       | ALTA            |                  |                     
          16 | 2021-10-04       | INICIAL         |          8950.00 |                     
          17 | 2021-12-04       | ALTA            |                  |                     
          17 | 2021-12-04       | INICIAL         |          9800.00 |                     
          18 | 2022-02-03       | INICIAL         |         10650.00 |             10650.00
          18 | 2022-02-03       | ALTA            |                  |             10650.00
          18 | 2024-02-20       | TRASLADO        |                  |             10650.00
          19 | 2022-04-05       | INICIAL         |         11500.00 |             11500.00
          19 | 2022-04-05       | ALTA            |                  |             11500.00
          20 | 2022-06-05       | ALTA            |                  |                     
          20 | 2022-06-05       | INICIAL         |          3850.00 |                     
          20 | 2025-01-10       | PROMOCION       |          6600.00 |              6600.00
          20 | 2025-07-01       | AJUSTE          |          7100.00 |              7100.00
          21 | 2022-08-05       | ALTA            |                  |                     
          21 | 2022-08-05       | INICIAL         |          4700.00 |                     
          22 | 2022-10-05       | ALTA            |                  |                     
          22 | 2022-10-05       | INICIAL         |          5550.00 |                     
          23 | 2022-12-05       | ALTA            |                  |                     
          23 | 2022-12-05       | INICIAL         |          6400.00 |                     
          23 | 2025-07-08       | BAJA            |                  |                     
          24 | 2023-02-04       | INICIAL         |          7250.00 |              7250.00
          24 | 2023-02-04       | ALTA            |                  |              7250.00
          25 | 2023-04-06       | INICIAL         |          8100.00 |              8100.00
          25 | 2023-04-06       | ALTA            |                  |              8100.00
          25 | 2025-07-01       | AJUSTE          |          6100.00 |              6100.00
          26 | 2023-06-06       | INICIAL         |          8950.00 |              8950.00
          26 | 2023-06-06       | ALTA            |                  |              8950.00
          27 | 2023-08-06       | ALTA            |                  |                     
          27 | 2023-08-06       | INICIAL         |          9800.00 |                     
          28 | 2023-10-06       | INICIAL         |         10650.00 |             10650.00
          28 | 2023-10-06       | ALTA            |                  |             10650.00
          29 | 2023-12-06       | ALTA            |                  |                     
          29 | 2023-12-06       | INICIAL         |         11500.00 |                     
          30 | 2024-02-05       | INICIAL         |          3850.00 |              3850.00
          30 | 2024-02-05       | ALTA            |                  |              3850.00
(84 rows)

 id_empleado |      empleado      | salario  
-------------+--------------------+----------
          29 | Francisco Aguilar  | 11500.00
          19 | Ricardo Gutiérrez  | 11500.00
           9 | Fernando Ramírez   | 11500.00
          11 | Roberto Flores     | 10800.00
          18 | Lucía Ortiz        | 10650.00
          28 | Rocío Ruiz         | 10650.00
           6 | Gabriela Hernández | 10500.00
          17 | Pedro Cruz         |  9800.00
          27 | Eduardo Mendoza    |  9800.00
           2 | María González     |  9200.00
          26 | Marta Álvarez      |  8950.00
          16 | Cristina Morales   |  8950.00
           5 | José Martínez      |  8100.00
          24 | Patricia Jiménez   |  7250.00
          14 | Valeria Díaz       |  7250.00
          20 | Karla Chávez       |  7100.00
           3 | Carlos Rodríguez   |  6400.00
          25 | Alejandro Romero   |  6100.00
          13 | Diego Gómez        |  5750.00
          22 | Silvia Vargas      |  5550.00
          12 | Daniela Rivera     |  5550.00
           8 | Andrea Sánchez     |  5300.00
           4 | Ana López          |  4900.00
           1 | Luis Pérez         |  4700.00
          21 | Manuel Ramos       |  4700.00
          10 | Paola Torres       |  3850.00
          30 | Claudia Medina     |  3850.00
(27 rows)

 id_empleado | primer_apellido | segundo_apellido | primer_nombre | segundo_nombre 
-------------+-----------------+------------------+---------------+----------------
          22 | Vargas          |                  | Silvia        | 
          10 | Torres          |                  | Paola         | 
           8 | Sánchez         |                  | Andrea        | 
          28 | Ruiz            |                  | Rocío         | 
          25 | Romero          |                  | Alejandro     | 
           3 | Rodríguez       |                  | Carlos        | 
          12 | Rivera          |                  | Daniela       | 
          15 | Reyes           |                  | Jorge         | 
          21 | Ramos           |                  | Manuel        | 
           9 | Ramírez         |                  | Fernando      | 
           1 | Pérez           |                  | Luis          | 
          18 | Ortiz           |                  | Lucía         | 
          16 | Morales         |                  | Cristina      | 
          27 | Mendoza         |                  | Eduardo       | 
          30 | Medina          |                  | Claudia       | 
           5 | Martínez        |                  | José          | 
           4 | López           |                  | Ana           | 
          24 | Jiménez         |                  | Patricia      | 
           6 | Hernández       |                  | Gabriela      | 
          19 | Gutiérrez       |                  | Ricardo       | 
           2 | González        |                  | María         | 
          13 | Gómez           |                  | Diego         | 
           7 | García          |                  | Miguel        | 
          11 | Flores          |                  | Roberto       | 
          14 | Díaz            |                  | Valeria       | 
          17 | Cruz            |                  | Pedro         | 
          20 | Chávez          |                  | Karla         | 
          23 | Castillo        |                  | Óscar         | 
          26 | Álvarez         |                  | Marta         | 
          29 | Aguilar         |                  | Francisco     | 
(30 rows)

 nombre_departamento | id_empleado |      empleado      |  estado  
---------------------+-------------+--------------------+----------
 Comercial           |          29 | Francisco Aguilar  | ACTIVO
 Comercial           |          19 | Ricardo Gutiérrez  | ACTIVO
 Comercial           |          18 | Lucía Ortiz        | ACTIVO
 Comercial           |           9 | Fernando Ramírez   | ACTIVO
 Comercial           |          28 | Rocío Ruiz         | ACTIVO
 Comercial           |           8 | Andrea Sánchez     | ACTIVO
 Finanzas            |          14 | Valeria Díaz       | ACTIVO
 Finanzas            |          24 | Patricia Jiménez   | ACTIVO
 Finanzas            |           4 | Ana López          | ACTIVO
 Finanzas            |           5 | José Martínez      | ACTIVO
 Finanzas            |          15 | Jorge Reyes        | INACTIVO
 Finanzas            |          25 | Alejandro Romero   | ACTIVO
 Operaciones         |          26 | Marta Álvarez      | ACTIVO
 Operaciones         |          17 | Pedro Cruz         | ACTIVO
 Operaciones         |           7 | Miguel García      | INACTIVO
 Operaciones         |           6 | Gabriela Hernández | ACTIVO
 Operaciones         |          27 | Eduardo Mendoza    | ACTIVO
 Operaciones         |          16 | Cristina Morales   | ACTIVO
 Recursos Humanos    |          20 | Karla Chávez       | ACTIVO
 Recursos Humanos    |          11 | Roberto Flores     | ACTIVO
 Recursos Humanos    |          30 | Claudia Medina     | ACTIVO
 Recursos Humanos    |           1 | Luis Pérez         | ACTIVO
 Recursos Humanos    |          21 | Manuel Ramos       | ACTIVO
 Recursos Humanos    |          10 | Paola Torres       | ACTIVO
 Tecnología          |          23 | Óscar Castillo     | INACTIVO
 Tecnología          |          13 | Diego Gómez        | ACTIVO
 Tecnología          |           2 | María González     | ACTIVO
 Tecnología          |          12 | Daniela Rivera     | ACTIVO
 Tecnología          |           3 | Carlos Rodríguez   | ACTIVO
 Tecnología          |          22 | Silvia Vargas      | ACTIVO
(30 rows)

 id_empleado | empleado | promedio_ultimos_12_meses 
-------------+----------+---------------------------
(0 rows)

 nombre_departamento | jefe_departamento  | id_empleado |      empleado
---------------------+--------------------+-------------+--------------------
 Comercial           | Fernando Ramírez   |          29 | Francisco Aguilar
 Comercial           | Fernando Ramírez   |          19 | Ricardo Gutiérrez
 Comercial           | Fernando Ramírez   |          18 | Lucía Ortiz
 Comercial           | Fernando Ramírez   |           9 | Fernando Ramírez
 Comercial           | Fernando Ramírez   |          28 | Rocío Ruiz
 Comercial           | Fernando Ramírez   |           8 | Andrea Sánchez
 Finanzas            | Ana López          |          14 | Valeria Díaz
 Finanzas            | Ana López          |          24 | Patricia Jiménez
 Finanzas            | Ana López          |           4 | Ana López
 Finanzas            | Ana López          |           5 | José Martínez
 Finanzas            | Ana López          |          15 | Jorge Reyes
 Finanzas            | Ana López          |          25 | Alejandro Romero
 Operaciones         | Gabriela Hernández |          26 | Marta Álvarez
 Operaciones         | Gabriela Hernández |          17 | Pedro Cruz
 Operaciones         | Gabriela Hernández |           7 | Miguel García
 Operaciones         | Gabriela Hernández |           6 | Gabriela Hernández
 Operaciones         | Gabriela Hernández |          27 | Eduardo Mendoza
 Operaciones         | Gabriela Hernández |          16 | Cristina Morales
 Recursos Humanos    | Roberto Flores     |          20 | Karla Chávez
 Recursos Humanos    | Roberto Flores     |          11 | Roberto Flores
 Recursos Humanos    | Roberto Flores     |          30 | Claudia Medina
 Recursos Humanos    | Roberto Flores     |           1 | Luis Pérez
 Recursos Humanos    | Roberto Flores     |          21 | Manuel Ramos
 Recursos Humanos    | Roberto Flores     |          10 | Paola Torres
 Tecnología          | María González     |          23 | Óscar Castillo
 Tecnología          | María González     |          13 | Diego Gómez
 Tecnología          | María González     |           2 | María González
 Tecnología          | María González     |          12 | Daniela Rivera
 Tecnología          | María González     |           3 | Carlos Rodríguez
 Tecnología          | María González     |          22 | Silvia Vargas
(30 rows)


