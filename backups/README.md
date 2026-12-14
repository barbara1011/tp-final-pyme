# Respaldo de PostgreSQL

El archivo `pyme_ropa_final.backup` contiene el respaldo completo de la base de datos desarrollada para el Trabajo Final.

Incluye los tres esquemas del proyecto:

- public: modelo transaccional OLTP.
- staging: área de preparación de datos.
- dw: Data Warehouse.

El respaldo fue generado mediante pgAdmin en formato Custom y utilizado exitosamente para migrar la base de datos a AWS EC2, mediante PostgreSQL 17 y Docker.

La restauración y los principales indicadores comerciales fueron validados correctamente.
