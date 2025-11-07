SELECT
	p.producto_descripcion,
	sum(s.unidad_venta) as unidad_venta,
	s.precio_unitario

FROM
    ventas s

INNER JOIN
    productos p ON s.producto_id = p.producto_id

GROUP BY 
	s.producto_id

ORDER BY
	unidad_venta DESC

LIMIT 3