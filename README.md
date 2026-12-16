# Trabajo Final — Análisis de datos para una PyME de ropa

## 1. Descripción del proyecto

El proyecto consiste en el desarrollo de una solución orientada al análisis de la actividad comercial de una PyME de ropa.

La solución integra una base de datos transaccional (OLTP), un proceso de extracción, transformación y carga de datos (ETL), un Data Warehouse (OLAP), informes interactivos en Power BI y un despliegue en la infraestructura de AWS.

## 2. Objetivos

- Implementar un modelo de base de datos transaccional.
- Recuperar, transformar y validar los datos disponibles.
- Construir un Data Warehouse mediante un modelo estrella.
- Desarrollar indicadores de desempeño comercial.
- Implementar dashboards interactivos en Power BI.
- Desplegar la base de datos en un entorno de computación en la nube.
- Garantizar la consistencia de los principales indicadores entre los diferentes modelos.

## 3. Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| PostgreSQL 17.12 | Motor de base de datos |
| pgAdmin 4 | Administración y consultas SQL |
| SQL | Transformación y validación de datos |
| DAX Studio | Extracción de datos |
| Power BI Desktop | Visualización y análisis |
| DAX | Medidas e indicadores comerciales |
| Power Query | Conexión y preparación de datos |
| AWS EC2 | Infraestructura en la nube |
| Amazon Linux 2023 | Sistema operativo del servidor |
| Docker 25.0.14 | Contenedorización |
| Docker Compose 2.39.4 | Configuración del despliegue |
| SSH | Conexión remota cifrada |
| GitHub | Control de versiones y documentación |

## 4. Arquitectura de la solución

El flujo de procesamiento de datos se organiza en las siguientes etapas:

1. Extracción de los datos disponibles mediante DAX Studio.
2. Importación de archivos CSV al esquema staging.
3. Transformación y reconstrucción de la base transaccional.
4. Carga de los datos en el Data Warehouse.
5. Validación de integridad y consistencia.
6. Migración de PostgreSQL a AWS EC2 mediante Docker.
7. Conexión de Power BI con el Data Warehouse mediante un túnel SSH.

## 5. Estructura de la base de datos

La base de datos pyme_ropa contiene 37 tablas distribuidas en tres esquemas.

| Esquema | Función | Tablas |
|---|---|---:|
| staging | Preparación y recuperación de datos | 9 |
| public | Modelo transaccional OLTP | 19 |
| dw | Modelo analítico OLAP | 9 |
| Total | | 37 |

## 6. Modelo dimensional

El Data Warehouse utiliza un modelo estrella compuesto por una tabla de hechos y ocho dimensiones.

**Tabla de hechos:**

- fact_ventas

**Dimensiones:**

- dim_tiempo
- dim_cliente
- dim_producto
- dim_empleado
- dim_sucursal
- dim_promocion
- dim_canal
- dim_metodo_pago

La granularidad de la tabla de hechos corresponde a una línea de venta.

## 7. Indicadores comerciales

| Indicador | Resultado |
|---|---:|
| Líneas de venta | 8.956 |
| Tickets | 2.983 |
| Unidades vendidas | 9.835 |
| Clientes registrados | 496 |
| Clientes activos | 427 |
| Ventas totales | $318.391.771,84 |
| Costo total | $129.072.050,84 |
| Margen bruto | $189.319.721,00 |
| Margen porcentual | 59,46 % |
| Ticket promedio | $106.735,42 |
| Gasto promedio por cliente | $745.648,18 |
| Frecuencia de compra | 6,99 |
| Crecimiento interanual comparable | 1,82 % |
| Cumplimiento del objetivo de ventas | 92,26 % |

Los principales indicadores fueron contrastados entre el modelo transaccional, el modelo analítico, PostgreSQL local, PostgreSQL en AWS y Power BI.

## 8. Dashboards desarrollados

El informe de Power BI está organizado en cuatro páginas:

### Resumen Ejecutivo

Presenta los indicadores generales de ventas, margen, cantidades vendidas, métodos de pago, categorías y canales de venta.

### Análisis de ventas y productos

Permite analizar el ticket promedio, precio promedio, crecimiento interanual, participación por categoría, campañas y productos más vendidos.

### Análisis de clientes

Presenta indicadores de clientes activos, frecuencia de compra, gasto promedio, distribución demográfica y ventas por provincia.

### Objetivos comerciales

Compara los resultados obtenidos con los objetivos de ventas y margen, incluyendo indicadores de cumplimiento y diferencias por categoría y sucursal.

## 9. Despliegue en AWS

La base de datos fue desplegada en una instancia EC2 con las siguientes características:

- Región: América del Sur, São Paulo.
- Tipo de instancia: t3.micro.
- Sistema operativo: Amazon Linux 2023.
- Motor de base de datos: PostgreSQL 17.12.
- Despliegue mediante Docker y Docker Compose.
- Almacenamiento persistente.
- Utilización del plan gratuito de AWS y sus créditos disponibles.

## 10. Conexión remota

El acceso a PostgreSQL desde pgAdmin y Power BI se realiza mediante un túnel SSH.

| Parámetro | Configuración |
|---|---|
| Host local | 127.0.0.1 |
| Puerto local | 5434 |
| Puerto remoto PostgreSQL | 5432 |
| Base de datos | pyme_ropa |
| Usuario de lectura | powerbi_lector |

No se requiere exponer públicamente el puerto de PostgreSQL.

Las credenciales reales y las claves privadas se mantienen fuera del repositorio.

## 11. Organización del repositorio

| Archivo o carpeta | Contenido |
|---|---|
| README.md | Presentación general del proyecto |
| .gitignore | Exclusión de archivos privados |
| .env.example | Plantilla de variables de entorno |
| compose.yaml | Configuración de Docker Compose |
| sql/ | Exportación definitiva y consultas de validación |
| backups/ | Respaldo de PostgreSQL |
| powerbi/ | Informe de Business Intelligence |
| evidencias/ | Evidencias del desarrollo y despliegue |
| documentacion/ | Documentación técnica del proyecto |

## 12. Validaciones realizadas

- Existencia de los tres esquemas.
- Verificación de las 37 tablas.
- Validación de las ocho dimensiones.
- Verificación de las claves primarias y foráneas.
- Comparación de los indicadores OLTP y OLAP.
- Verificación de los indicadores comerciales en AWS.
- Comprobación del funcionamiento de Docker y PostgreSQL.
- Validación de la conexión remota mediante pgAdmin.
- Configuración y actualización de Power BI desde AWS.

## 13. Conclusión

La solución desarrollada permite integrar el almacenamiento transaccional, el procesamiento analítico y la visualización de información comercial en un entorno de computación en la nube.

Los resultados obtenidos permiten demostrar la consistencia de los principales indicadores entre los diferentes componentes del proyecto.

## Acceso al dashboard

El informe de Business Intelligence se encuentra publicado
en Power BI Service.

[Visualizar dashboard interactivo en Power BI](https://app.powerbi.com/view?r=eyJrIjoiZmQ5NTliODUtOWRlYy00ZGFmLWI3YTMtNWE3N2YzYWM5YWVmIiwidCI6IjQ0ODlmOWZiLTc3ZDgtNGE0Ny1iNzcxLWQwY2Y3OGQxNjJiMCIsImMiOjR9)

### Condiciones de acceso

- Requiere autenticación mediante una cuenta Microsoft compatible.
- La publicación pública se encuentra restringida por la
  configuración administrativa de la organización.

### Alternativa de acceso

El archivo PBIX se encuentra disponible en la carpeta powerbi
del repositorio y puede abrirse mediante Power BI Desktop.

Las instrucciones para establecer la conexión con PostgreSQL
en AWS se encuentran en el manual de instalación.

