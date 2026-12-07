
USE DataShield360;
GO

BEGIN TRY

    EXEC dbo.sp_ProcesarVenta
        @id_venta = 1;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;

END CATCH;
GO

-- Verificar que el inventario no haya cambiado
SELECT
    p.nombre_producto,
    i.cantidad AS Stock_Actual
FROM dbo.Inventario AS i
INNER JOIN dbo.Productos AS p
    ON i.id_producto = p.id_producto
WHERE p.nombre_producto = 'Laptop Lenovo'
  AND i.id_almacen = 1;

-- Verificar cantidad de procesamientos
SELECT
    id_venta,
    COUNT(*) AS Veces_Procesada
FROM dbo.VentasProcesadas
WHERE id_venta = 1
GROUP BY id_venta;
GO
