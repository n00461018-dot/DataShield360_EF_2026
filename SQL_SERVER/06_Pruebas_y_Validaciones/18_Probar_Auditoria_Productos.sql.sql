
USE DataShield360;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @id_prueba INT;
    DECLARE @auditoria_inicial INT;

    SELECT @auditoria_inicial =
        ISNULL(MAX(id_auditoria), 0)
    FROM dbo.Auditoria;

    -- 1. Insertar producto temporal
    INSERT INTO dbo.Productos
        (nombre_producto, descripcion, categoria,
         precio, stock_minimo, estado)
    VALUES
        ('Producto Prueba Auditoria',
         'Producto temporal para pruebas',
         'Tecnologia', 100.00, 5, 'Activo');

    SET @id_prueba = SCOPE_IDENTITY();

    -- 2. Modificar el precio
    UPDATE dbo.Productos
    SET precio = 150.00
    WHERE id_producto = @id_prueba;

    -- 3. Eliminar producto temporal
    DELETE FROM dbo.Productos
    WHERE id_producto = @id_prueba;

    -- 4. Verificar los registros generados
    SELECT
        id_auditoria,
        tipo_operacion,
        id_registro,
        datos_anteriores,
        datos_nuevos
    FROM dbo.Auditoria
    WHERE nombre_tabla = 'Productos'
      AND id_registro = @id_prueba
      AND id_auditoria > @auditoria_inicial
    ORDER BY id_auditoria;

    -- 5. Revertir toda la prueba
    ROLLBACK TRANSACTION;

    PRINT 'Prueba finalizada y revertida.';

END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;
END CATCH;
GO
