
USE [DataShield360];
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @id_venta_prueba INT;
    DECLARE @id_producto_prueba INT;

    ------------------------------------------------
    -- 1. PRUEBA DEL TRIGGER DE VENTAS
    ------------------------------------------------

    -- INSERT
    INSERT INTO dbo.Ventas
        (id_cliente, id_sucursal, fecha_venta, total, estado)
    VALUES
        (1, 1, SYSDATETIME(), 100, 'Registrada');

    SET @id_venta_prueba = SCOPE_IDENTITY();

    -- UPDATE
    UPDATE dbo.Ventas
    SET estado = 'Confirmada'
    WHERE id_venta = @id_venta_prueba;

    -- DELETE
    DELETE FROM dbo.Ventas
    WHERE id_venta = @id_venta_prueba;

    ------------------------------------------------
    -- 2. PRUEBA DEL TRIGGER DE PRODUCTOS
    ------------------------------------------------

    -- INSERT
    INSERT INTO dbo.Productos
        (nombre_producto, descripcion, categoria,
         precio, stock_minimo)
    VALUES
        ('PRODUCTO PRUEBA AUDITORIA',
         'Registro temporal',
         'Pruebas', 100.00, 5);

    SET @id_producto_prueba = SCOPE_IDENTITY();

    -- UPDATE
    UPDATE dbo.Productos
    SET precio = 150.00
    WHERE id_producto = @id_producto_prueba;

    -- DELETE
    DELETE FROM dbo.Productos
    WHERE id_producto = @id_producto_prueba;

    ------------------------------------------------
    -- 3. MOSTRAR RESULTADOS DE AUDITORIA
    ------------------------------------------------

    SELECT *
    FROM dbo.Auditoria
    WHERE
        (nombre_tabla = 'Ventas'
         AND id_registro = @id_venta_prueba)
        OR
        (nombre_tabla = 'Productos'
         AND id_registro = @id_producto_prueba)
    ORDER BY id_auditoria;

    ------------------------------------------------
    -- 4. REVERTIR TODAS LAS OPERACIONES
    ------------------------------------------------

    ROLLBACK TRANSACTION;

    PRINT 'Pruebas completadas. Cambios revertidos.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
