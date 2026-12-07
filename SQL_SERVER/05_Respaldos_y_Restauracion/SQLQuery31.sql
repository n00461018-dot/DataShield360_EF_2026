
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

BEGIN TRY

    -- Obtener datos de una venta existente
    SELECT
        @id_cliente = id_cliente,
        @id_sucursal = id_sucursal
    FROM dbo.Ventas
    WHERE id_venta = 1;

    -- Obtener precio y stock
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

    IF @stock IS NULL OR @precio IS NULL
       OR @id_cliente IS NULL OR @id_almacen IS NULL
        THROW 50010, 'Faltan datos para realizar la prueba.', 1;

    SET @cantidad = @stock + 1;

    BEGIN TRANSACTION;

    -- Crear venta temporal
    INSERT INTO dbo.Ventas
    (id_cliente, id_sucursal, fecha_venta, total, estado)
    VALUES
    (@id_cliente, @id_sucursal, SYSDATETIME(),
     @precio * @cantidad, 'Confirmada');

    SET @id_venta = SCOPE_IDENTITY();

    -- Registrar detalle temporal
    INSERT INTO dbo.DetalleVentas
    (id_venta, id_producto, cantidad, precio_unitario)
    VALUES
    (@id_venta, 1, @cantidad, @precio);

    -- Intentar procesar la venta
    EXEC dbo.sp_ProcesarVenta
        @id_venta = @id_venta;

    -- Si procesa inesperadamente, revertir
    ROLLBACK TRANSACTION;

    SELECT 'ERROR: La venta fue procesada inesperadamente'
    AS Resultado;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Codigo_Error,
        ERROR_MESSAGE() AS Mensaje,
        'Transaccion revertida' AS Resultado;

END CATCH;

-- Verificar inventario
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Final
FROM dbo.Inventario
WHERE id_producto = 1
AND id_almacen = @id_almacen;
GO
