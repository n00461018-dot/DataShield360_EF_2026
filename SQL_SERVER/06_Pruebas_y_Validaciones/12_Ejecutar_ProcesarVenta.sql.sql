
USE DataShield360;
GO

EXEC dbo.sp_ProcesarVenta
    @id_venta = 1;
GO

-- Verificar el inventario
SELECT
    p.nombre_producto,
    i.cantidad AS Stock_Actual
FROM dbo.Inventario AS i
INNER JOIN dbo.Productos AS p
    ON i.id_producto = p.id_producto
WHERE p.nombre_producto = 'Laptop Lenovo'
  AND i.id_almacen = 1;

-- Verificar el procesamiento
SELECT *
FROM dbo.VentasProcesadas
WHERE id_venta = 1;
GO

