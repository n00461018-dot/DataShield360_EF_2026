
USE DataShield360;
GO

SET XACT_ABORT ON;

DECLARE @id_venta INT;
DECLARE @id_cliente INT;
DECLARE @id_sucursal INT;
DECLARE @id_almacen INT;
DECLARE @stock INT;
DECLARE @precio DECIMAL(10,2);
DECLARE @cantidad INT;

-- Obtener datos existentes
SELECT
    @id_cliente = id_cliente,
    @id_sucursal = id_sucursal
FROM dbo.Ventas
WHERE id_venta = 1;

SELECT @precio = precio
FROM dbo.Productos
WHERE id_producto = 1;

SELECT @id_almacen = id_almacen
FROM dbo.Almacenes
WHERE id_sucursal = @id_sucursal
AND estado = 'Activo';

SELECT @stock = cantidad
FROM dbo.Inventario
WHERE id_producto = 1
AND id_almacen = @id_almacen;

IF @stock IS NULL OR @id_cliente IS NULL
    THROW 50010, 'No se encontraron los datos necesarios.', 1;

SET @cantidad = @stock + 1;

BEGIN TRY

    BEGIN TRANSACTION;

    INSERT INTO dbo.Ventas
        (id_cliente, id_sucursal, fecha_venta, total, estado)
    VALUES
        (@id_cliente, @id_sucursal, SYSDATETIME(),
         @precio * @cantidad, 'Confirmada');

    SET @id_venta = SCOPE_IDENTITY();

    INSERT INTO dbo.DetalleVentas
        (id_venta, id_producto, cantidad,
         precio_unitario, subtotal)
    VALUES
        (@id_venta, 1, @cantidad,
         @precio, @precio * @cantidad);

    EXEC dbo.sp_ProcesarVenta
        @id_venta = @id_venta;

    -- Si llegara aquí, la prueba no fue satisfactoria
    ROLLBACK TRANSACTION;

    SELECT 'ERROR: La venta no fue rechazada' AS Resultado;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Codigo_Error,
        ERROR_MESSAGE() AS Mensaje,
        'Rechazo esperado; transaccion revertida'
            AS Resultado;

END CATCH;

-- Comprobar inventario final
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Final
FROM dbo.Inventario
WHERE id_producto = 1
AND id_almacen = @id_almacen;
GO
