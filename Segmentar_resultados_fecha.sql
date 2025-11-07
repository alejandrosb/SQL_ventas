SELECT
    DATE(s.venta_fecha) AS venta_fecha,      
    p.producto_linea,  
    w.warehouse_nombre,                          
    SUM(s.unidad_venta * s.precio_unitario) AS ingresos_brutos,
    SUM(s.descuento_monto) AS total_descuento,
    SUM(s.unidad_venta * s.precio_unitario - s.descuento_monto) AS ingresos_netos

FROM
    ventas s

JOIN
    productos p ON s.producto_id = p.producto_id

JOIN
    warehouses w ON s.warehouse_id = w.warehouse_id

WHERE
     s.venta_fecha >= '2025-03-01'

GROUP BY
    venta_fecha,
    p.producto_linea,
    w.warehouse_nombre