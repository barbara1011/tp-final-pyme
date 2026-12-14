# Alcance del MVP

## Objetivo

Desarrollar una solución de Business Intelligence para una PyME de indumentaria que permita integrar, transformar y analizar los datos comerciales para facilitar la toma de decisiones.

## Funcionalidades incluidas

- Base de datos transaccional OLTP en PostgreSQL.
- Proceso de extracción, transformación y carga de datos (ETL).
- Data Warehouse con modelo estrella.
- Validación de integridad y consistencia de los datos.
- Resumen ejecutivo de indicadores comerciales.
- Análisis de ventas y productos.
- Análisis de clientes y comportamiento de compra.
- Seguimiento de objetivos comerciales.
- Filtros interactivos en Power BI.
- Despliegue de la base de datos en AWS EC2 mediante Docker.
- Conexión remota entre Power BI y PostgreSQL mediante un túnel SSH.

## Funcionalidades fuera del alcance

- Sistema de facturación electrónica.
- Plataforma de comercio electrónico.
- Interfaz propia para el registro de ventas.
- Predicción de ventas mediante inteligencia artificial.
- Automatización programada del proceso ETL.

## Criterios de aceptación

- Base de datos operativa en AWS.
- Disponibilidad de las 37 tablas distribuidas en los esquemas staging, public y dw.
- Consistencia de los indicadores entre OLTP, OLAP y Power BI.
- Funcionamiento de los cuatro dashboards interactivos.
- Disponibilidad del código, respaldo y documentación en GitHub.

## Demostración

Durante la demo se mostrará el modelo dimensional, la infraestructura desplegada en AWS, la conexión remota con PostgreSQL y el funcionamiento de los cuatro dashboards de Power BI.

Los datos utilizados son ficticios y tienen fines académicos.
