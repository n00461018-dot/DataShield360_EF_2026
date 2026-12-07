
USE DataShield360;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Simular stock insuficiente
    UPDATE dbo.Inventario
    SET cantidad = 2
    WHERE id_producto = 1
      AND id_almacen = 1;

    -- Generar alertas
    EXEC dbo.sp_GenerarAlertasStock;

    -- Comprobar alerta generada
    SELECT *
    FROM dbo.AlertasStock
    WHERE id_producto = 1
      AND id_almacen = 1;

    -- Restaurar datos originales
    ROLLBACK TRANSACTION;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;

-- Verificar stock restaurado
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Final
FROM dbo.Inventario
WHERE id_producto = 1
  AND id_almacen = 1;
GO
