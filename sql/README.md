# Scripts SQL

Esta carpeta contiene los archivos SQL del Trabajo Final de una PyME de indumentaria.

## Estructura de la base de datos

- **public:** modelo transaccional OLTP, con 19 tablas y 13.126 registros.
- **staging:** área de preparación de datos, con 9 tablas y 11.417 registros.
- **dw:** modelo analítico OLAP, con 8 dimensiones, 1 tabla de hechos y 11.417 registros.

## Archivo 03_base_final.sql

Exportación completa realizada mediante PostgreSQL 17.12.

Incluye:

- 37 tablas.
- 2 vistas.
- 28 claves primarias.
- 30 claves foráneas.
- Secuencias y registros.
- 8.956 líneas de venta correspondientes a 2.983 tickets.

Los datos utilizados son ficticios y tienen fines académicos.
