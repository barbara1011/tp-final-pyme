-- ============================================
-- TP FINAL - PYME DE INDUMENTARIA
-- VALIDACIONES DE LA BASE DE DATOS
-- ============================================


-- 1. Verificar los esquemas existentes

SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('public', 'staging', 'dw')
ORDER BY schema_name;


-- 2. Cantidad de tablas por esquema

SELECT
    table_schema AS esquema,
    COUNT(*) AS cantidad_tablas
FROM information_schema.tables
WHERE table_schema IN ('public', 'staging', 'dw')
AND table_type = 'BASE TABLE'
GROUP BY table_schema
ORDER BY table_schema;


-- 3. Validacion de la base transaccional OLTP

SELECT 'Clientes' AS tabla, COUNT(*) AS registros
FROM public.clientes

UNION ALL
SELECT 'Productos', COUNT(*)
FROM public.productos

UNION ALL
SELECT 'Variantes', COUNT(*)
FROM public.variantes

UNION ALL
SELECT 'Sucursales', COUNT(*)
FROM public.sucursales

UNION ALL
SELECT 'Empleados', COUNT(*)
FROM public.empleados

UNION ALL
SELECT 'Ventas cabecera', COUNT(*)
FROM public.ventas_cabecera

UNION ALL
SELECT 'Ventas detalle', COUNT(*)
FROM public.ventas_detalle;


-- 4. Validacion del Data Warehouse OLAP

SELECT 'dim_canal' AS tabla, COUNT(*) AS registros
FROM dw.dim_canal

UNION ALL
SELECT 'dim_cliente', COUNT(*)
FROM dw.dim_cliente

UNION ALL
SELECT 'dim_empleado', COUNT(*)
FROM dw.dim_empleado

UNION ALL
SELECT 'dim_metodo_pago', COUNT(*)
FROM dw.dim_metodo_pago

UNION ALL
SELECT 'dim_producto', COUNT(*)
FROM dw.dim_producto

UNION ALL
SELECT 'dim_promocion', COUNT(*)
FROM dw.dim_promocion

UNION ALL
SELECT 'dim_sucursal', COUNT(*)
FROM dw.dim_sucursal

UNION ALL
SELECT 'dim_tiempo', COUNT(*)
FROM dw.dim_tiempo

UNION ALL
SELECT 'fact_ventas', COUNT(*)
FROM dw.fact_ventas;


-- 5. Validacion de indicadores comerciales

SELECT
    COUNT(*) AS lineas_venta,

    COUNT(DISTINCT nro_ticket) AS tickets,

    SUM(cantidad) AS unidades_vendidas,

    SUM(subtotal) AS ventas_totales,

    SUM(cantidad * costo_historico) AS costo_total,

    SUM(subtotal) -
    SUM(cantidad * costo_historico) AS margen_bruto,

    ROUND(
        (
            SUM(subtotal) -
            SUM(cantidad * costo_historico)
        ) * 100.0 /
        NULLIF(SUM(subtotal), 0),
        2
    ) AS margen_porcentual

FROM dw.fact_ventas;


-- 6. Validacion de identificadores unicos

SELECT
    COUNT(*) AS cantidad_lineas,
    COUNT(DISTINCT id_fact_venta) AS ids_unicos
FROM dw.fact_ventas;


-- 7. Validacion de clientes activos

SELECT
    COUNT(DISTINCT id_cliente) AS clientes_activos
FROM dw.fact_ventas;


-- 8. Identificacion del servidor conectado

SELECT
    current_database() AS base_de_datos,
    current_user AS usuario,
    inet_server_addr() AS direccion_servidor,
    inet_server_port() AS puerto,
    version() AS version_postgresql;
