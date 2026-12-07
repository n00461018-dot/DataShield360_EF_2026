
USE DataShield360;
GO

SELECT
    v.id_venta,
    v.estado,
    p.nombre_producto,
    d.cantidad AS Cantidad_Vendida,
    a.nombre_almacen,
    i.cantidad AS Stock_Actual
FROM dbo.Ventas AS v
INNER JOIN dbo.DetalleVentas AS d
    ON v.id_venta = d.id_venta
INNER JOIN dbo.Productos AS p
    ON d.id_producto = p.id_producto
INNER JOIN dbo.Sucursales AS s
    ON v.id_sucursal = s.id_sucursal
INNER JOIN dbo.Almacenes AS a
    ON s.id_sucursal = a.id_sucursal
INNER JOIN dbo.Inventario AS i
    ON p.id_producto = i.id_producto
    AND a.id_almacen = i.id_almacen
ORDER BY v.id_venta;
