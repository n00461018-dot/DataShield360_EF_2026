
USE DataShield360;
GO

INSERT INTO dbo.DetalleVentas
    (id_venta, id_producto, cantidad, precio_unitario)
SELECT
    v.id_venta,
    p.id_producto,
    1,
    p.precio
FROM (VALUES
    (1, 'Laptop Lenovo'),
    (2, 'Impresora Epson'),
    (3, 'Router TP-Link')
) AS datos(id_venta, nombre_producto)
INNER JOIN dbo.Ventas AS v
    ON v.id_venta = datos.id_venta
INNER JOIN dbo.Productos AS p
    ON p.nombre_producto = datos.nombre_producto
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.DetalleVentas AS d
    WHERE d.id_venta = v.id_venta
      AND d.id_producto = p.id_producto
);
GO

SELECT
    d.id_detalle,
    d.id_venta,
    p.nombre_producto,
    d.cantidad,
    d.precio_unitario,
    d.subtotal
FROM dbo.DetalleVentas AS d
INNER JOIN dbo.Productos AS p
    ON d.id_producto = p.id_producto
ORDER BY d.id_venta;
