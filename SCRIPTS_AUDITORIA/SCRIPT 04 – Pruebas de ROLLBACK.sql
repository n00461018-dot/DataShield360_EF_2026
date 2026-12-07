
USE [DataShield360];
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @id_venta INT;
    DECLARE @id_producto INT;

    ------------------------------------------------
    -- 1. INSERTAR VENTA TEMPORAL
    ------------------------------------------------

    INSERT INTO dbo.Ventas
        (id_cliente, id_sucursal, fecha_venta, total, estado)
    VALUES
        (1, 1, SYSDATETIME(), 100, 'Registrada');

    SET @id_venta = SCOPE_IDENTITY();

    ------------------------------------------------
    -- 2. INSERTAR PRODUCTO TEMPORAL
    ------------------------------------------------

    INSERT INTO dbo.Productos
        (nombre_producto, descripcion, categoria,
         precio, stock_minimo)
    VALUES
        ('PRODUCTO ROLLBACK',
         'Prueba de reversión',
         'Pruebas', 100.00, 5);

    SET @id_producto = SCOPE_IDENTITY();

    ------------------------------------------------
    -- 3. MOSTRAR REGISTROS TEMPORALES
    ------------------------------------------------

    SELECT *
    FROM dbo.Auditoria
    WHERE
        (nombre_tabla = 'Ventas'
         AND id_registro = @id_venta)
        OR
        (nombre_tabla = 'Productos'
         AND id_registro = @id_producto);

    ------------------------------------------------
    -- 4. REVERTIR TRANSACCION
    ------------------------------------------------

    ROLLBACK TRANSACTION;

    PRINT 'ROLLBACK ejecutado correctamente.';

    ------------------------------------------------
    -- 5. COMPROBAR QUE NO EXISTEN LOS REGISTROS
    ------------------------------------------------

    SELECT *
    FROM dbo.Ventas
    WHERE id_venta = @id_venta;

    SELECT *
    FROM dbo.Productos
    WHERE id_producto = @id_producto;

    SELECT *
    FROM dbo.Auditoria
    WHERE
        (nombre_tabla = 'Ventas'
         AND id_registro = @id_venta)
        OR
        (nombre_tabla = 'Productos'
         AND id_registro = @id_producto);

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
