# Diseño de la solución

## 1. Diseño de interfaces

La interfaz de usuario se desarrolló mediante Power BI Desktop, organizando la información en cuatro dashboards interactivos.

### Resumen ejecutivo

Presenta los principales indicadores comerciales, ventas totales, margen, unidades vendidas y distribución de ventas.

### Análisis de ventas y productos

Permite analizar la evolución de las ventas, categorías, productos, promociones, ticket promedio y crecimiento interanual.

### Análisis de clientes

Permite conocer la cantidad de clientes activos, frecuencia de compra, gasto promedio y distribución demográfica y geográfica.

### Objetivos comerciales

Presenta el cumplimiento de los objetivos de ventas y margen, incluyendo las diferencias por categoría y sucursal.

## 2. Criterios de diseño

- Organización de la información según su finalidad.
- Navegación entre las cuatro páginas del informe.
- Utilización de indicadores visuales.
- Incorporación de filtros interactivos.
- Comparación de resultados comerciales.
- Identificación visual del cumplimiento de objetivos.

## 3. Modelo de datos transaccional

El modelo OLTP está implementado en PostgreSQL mediante 19 tablas pertenecientes al esquema public.

Contempla entidades relacionadas con clientes, productos, variantes, empleados, sucursales, promociones, medios de pago, proveedores, ventas y compras.

## 4. Modelo de datos analítico

El Data Warehouse utiliza un modelo estrella compuesto por ocho dimensiones y una tabla de hechos.

La tabla fact_ventas contiene 8.956 líneas de venta y permite realizar análisis desde diferentes perspectivas comerciales.

## 5. Evidencias de diseño

Las capturas de los dashboards y del modelo estrella se encuentran disponibles en el PDF de evidencias del repositorio.

La estructura de la base de datos se encuentra disponible en los scripts SQL y en el respaldo de PostgreSQL.

El archivo PBIX permite consultar e interactuar con el diseño final de las cuatro páginas del informe.

## 6. Modelo estrella

```mermaid
flowchart TD
    A[dim_tiempo] --> F[fact_ventas]
    B[dim_cliente] --> F
    C[dim_producto] --> F
    D[dim_empleado] --> F
    E[dim_sucursal] --> F
    G[dim_promocion] --> F
    H[dim_canal] --> F
    I[dim_metodo_pago] --> F
```
