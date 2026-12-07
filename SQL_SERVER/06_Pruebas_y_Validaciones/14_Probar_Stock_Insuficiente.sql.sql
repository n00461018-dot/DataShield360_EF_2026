
USE DataShield360;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Simular inventario insuficiente
    UPDATE dbo.Inventario
    SET cantidad = 0
    WHERE id_producto = 5
      AND id_almacen = 2;

    IF @@ROWCOUNT <> 1
        THROW 50010, 'No se encontro el inventario de prueba.', 1;

    -- 2. Confirmar temporalmente la venta 2
    UPDATE dbo.Ventas
    SET estado = 'Confirmada'
    WHERE id_venta = 2
      AND estado = 'Registrada';

    IF @@ROWCOUNT <> 1
        THROW 50011, 'No se pudo preparar la venta de prueba.', 1;

    -- 3. Intentar procesar sin existencias
    EXEC dbo.sp_ProcesarVenta
        @id_venta = 2;

    COMMIT TRANSACTION;

    PRINT 'La prueba no produjo el error esperado.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Resultado_Prueba;

END CATCH;
GO

-- 4. Comprobar que todo se restauro
SELECT
    v.id_venta,
    v.estado,
    p.nombre_producto,
    i.cantidad AS Stock_Actual
FROM dbo.Ventas AS v
INNER JOIN dbo.DetalleVentas AS d
    ON v.id_venta = d.id_venta
INNER JOIN dbo.Productos AS p
    ON d.id_producto = p.id_producto
INNER JOIN dbo.Inventario AS i
    ON i.id_producto = p.id_producto
WHERE v.id_venta = 2
  AND i.id_almacen = 2;

SELECT *
FROM dbo.VentasProcesadas
WHERE id_venta = 2;
GO
