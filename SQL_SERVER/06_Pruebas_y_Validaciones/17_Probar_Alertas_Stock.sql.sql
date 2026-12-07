
USE DataShield360;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Simular stock bajo
    UPDATE dbo.Inventario
    SET cantidad = 3
    WHERE id_producto = 1
      AND id_almacen = 1;

    -- 2. Generar alertas
    EXEC dbo.sp_GenerarAlertasStock;

    -- 3. Ejecutar nuevamente
    EXEC dbo.sp_GenerarAlertasStock;

    -- 4. Verificar alertas pendientes
    SELECT
        id_alerta,
        id_producto,
        id_almacen,
        stock_actual,
        stock_minimo,
        estado
    FROM dbo.AlertasStock
    WHERE id_producto = 1
      AND id_almacen = 1
      AND estado = 'Pendiente';

    -- 5. Comprobar cantidad de alertas
    SELECT
        COUNT(*) AS Alertas_Pendientes
    FROM dbo.AlertasStock
    WHERE id_producto = 1
      AND id_almacen = 1
      AND estado = 'Pendiente';

    -- 6. Revertir la prueba
    ROLLBACK TRANSACTION;

    PRINT 'Prueba revertida correctamente.';

END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;
END CATCH;
GO

-- Verificar el inventario restaurado
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Restaurado
FROM dbo.Inventario
WHERE id_producto = 1
  AND id_almacen = 1;
