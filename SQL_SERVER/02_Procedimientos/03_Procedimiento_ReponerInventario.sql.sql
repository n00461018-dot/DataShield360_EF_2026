
USE DataShield360;
GO

CREATE OR ALTER PROCEDURE dbo.sp_ReponerInventario
    @id_producto INT,
    @id_almacen INT,
    @cantidad INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        IF @cantidad IS NULL OR @cantidad <= 0
            THROW 50010, 'La cantidad debe ser mayor que cero.', 1;

        BEGIN TRANSACTION;

        UPDATE dbo.Inventario WITH (UPDLOCK)
        SET cantidad = cantidad + @cantidad,
            fecha_actualizacion = SYSDATETIME()
        WHERE id_producto = @id_producto
          AND id_almacen = @id_almacen
          AND cantidad <= 2147483647 - @cantidad;

        IF @@ROWCOUNT <> 1
            THROW 50011,
                'Inventario inexistente o cantidad fuera de rango.', 1;

        COMMIT TRANSACTION;

        SELECT
            id_producto,
            id_almacen,
            cantidad AS Stock_Actual
        FROM dbo.Inventario
        WHERE id_producto = @id_producto
          AND id_almacen = @id_almacen;

    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO

-- Comprobar que fue creado
SELECT
    name AS Nombre_Procedimiento
FROM sys.procedures
WHERE name = 'sp_ReponerInventario';
