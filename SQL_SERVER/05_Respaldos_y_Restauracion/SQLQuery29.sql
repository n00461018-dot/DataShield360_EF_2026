
INSERT INTO dbo.DetalleVentas
    (id_venta, id_producto, cantidad, precio_unitario)
VALUES
    (@id_venta, 1, @cantidad, @precio);
