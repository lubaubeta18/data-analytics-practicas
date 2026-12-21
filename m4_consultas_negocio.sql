
--- Pre entrega 4---
--consulta 1 resumen ejecutivo mensual--
USE Ventas_Tech_DB
SELECT 
MONTH(fecha_venta) AS mes,
SUM(cantidad*precio_unitario) AS total_facturado,
COUNT(*) AS cantidad_pedidos,
AVG(cantidad*precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- consulta 2 ranking de productos--
SELECT TOP 5
id_producto,
SUM(cantidad) AS unidades_vendidads,
SUM(cantidad*precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC;

-- consulta 3 clientes recurrentes--
SELECT 
id_cliente,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad*precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

--consulta 4 productos por encima y por debajo del promedio--
;WITH ventas_por_producto AS (
SELECT
id_producto,
SUM(cantidad*precio_unitario) AS total_producto
FROM ventas 
GROUP BY id_producto 
)
SELECT 
id_producto,
total_producto,
CASE
WHEN total_producto > (SELECT AVG(total_producto) FROM ventas_por_producto) THEN 'Por encima'
        ELSE 'Por debajo'
    END AS evaluacion_promedio
FROM ventas_por_producto
ORDER BY total_producto DESC;

--BLOQUE DE CIERRE 3 HALLAZGOS DE NEGOCIO--
--El producto 2 es el más vendido en cantidad (13 unidades vendidas) pero genera apenas $364 (solo el 5,6% de la facturación total).
--Todos los clientes/as fueron parejos en exactamente 2 pedidos cada uno en el mes de marzo 2024 pero los clientes 1 y 5 son los que explican el 73,6% ($4740) de la facturación total.
-- Alta concentración en solo dos productos, ya que sólo 2 de los 6 productos ( producto id 1 y 3) superaron el promedio de facturación y juntos concentraron la mayoría de los ingresos totales, liderados por el producto 1 que ocupa mas del 50% de la facturación total.
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

