
USE DataShield360;
GO

-- VERIFICAR STOCK ACTUAL
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Disponible
FROM dbo.Inventario
ORDER BY id_producto, id_almacen;

-- VERIFICAR DETALLES DE VENTAS
SELECT
    id_venta,
    id_producto,
    cantidad AS Cantidad_Solicitada
FROM dbo.DetalleVentas
ORDER BY id_venta, id_producto;
GO
