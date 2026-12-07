
USE DataShield360;
GO

BEGIN TRANSACTION;

BEGIN TRY
    EXEC dbo.sp_ProcesarVenta @id_venta = 1;

    SELECT
        p.nombre_producto,
        i.cantidad AS Stock_Despues
    FROM dbo.Inventario AS i
    INNER JOIN dbo.Productos AS p
        ON i.id_producto = p.id_producto
    WHERE p.nombre_producto = 'Laptop Lenovo'
      AND i.id_almacen = 1;

    SELECT *
    FROM dbo.VentasProcesadas
    WHERE id_venta = 1;

    ROLLBACK TRANSACTION;
    PRINT 'Prueba finalizada. Cambios revertidos.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT ERROR_MESSAGE();
END CATCH;
GO
