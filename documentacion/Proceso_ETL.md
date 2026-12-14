# Proceso ETL

## 1. Objetivo

Implementar un proceso de extracción, transformación y carga de datos que permita integrar la información comercial de una PyME de indumentaria en un Data Warehouse destinado al análisis mediante Power BI.

## 2. Extracción 

Se recuperaron los datos disponibles en el modelo analítico inicial mediante DAX Studio, exportándolos en formato CSV.

Los archivos fueron importados a PostgreSQL dentro del esquema "staging" , conservando los datos de origen.

## 3. Transformación 

Durante esta etapa se realizaron las siguientes operaciones:

- Conversión de tipos de datos.
- Normalización de fechas y valores numéricos.
- Reconstrucción de la base transaccional.
- Separación de productos y variantes.
- Reconstrucción de cabeceras y detalles de ventas.
- Identificación de registros únicos.
- Validación de relaciones entre entidades.
- Tratamiento de valores nulos sin inventar información.
- Verificación de importes, cantidades y costos históricos.
- Adecuación de los datos al modelo dimensional.

## 4. Carga 

Los datos transformados fueron incorporados al esquema transaccional "public" y posteriormente al esquema analítico "dw".

El Data Warehouse está compuesto por ocho dimensiones y una tabla de hechos.

La vista "dw.v_etl_ventas" forma parte de la lógica de transformación del modelo analítico.

## 5. Validación

| Indicador | Resultado |
|---|---:|
| Líneas de venta | 8.956 |
| Tickets | 2.983 |
| Unidades vendidas | 9.835 |
| Ventas totales | $318.391.771,84 |
| Costo total | $129.072.050,84 |
| Margen bruto | $189.319.721,00 |
| Margen porcentual | 59,46 % |

Los principales indicadores fueron contrastados entre PostgreSQL local, PostgreSQL desplegado en AWS y Power BI.

## 6. Despliegue

La base de datos definitiva fue migrada a AWS EC2 mediante un respaldo de PostgreSQL.

El entorno utiliza Amazon Linux 2023, Docker, Docker Compose y PostgreSQL 17.12.

Power BI accede al Data Warehouse mediante un túnel SSH y un usuario con permisos de lectura.

## 7. Consideraciones
La exportación SQL definitiva conserva la estructura y los registros del proyecto. Las consultas de validación permiten comprobar los principales resultados obtenidos.
