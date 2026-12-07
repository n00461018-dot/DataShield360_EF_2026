
USE DataShield360;
GO

CREATE OR ALTER PROCEDURE dbo.sp_GenerarAlertasStock
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Resolver alertas con stock suficiente
        UPDATE a
        SET a.estado = 'Resuelta'
        FROM dbo.AlertasStock AS a
        INNER JOIN dbo.Inventario AS i
            ON a.id_producto = i.id_producto
            AND a.id_almacen = i.id_almacen
        INNER JOIN dbo.Productos AS p
            ON i.id_producto = p.id_producto
        WHERE a.estado = 'Pendiente'
          AND i.cantidad >= p.stock_minimo;

        -- 2. Crear alertas por stock insuficiente
        INSERT INTO dbo.AlertasStock
            (id_producto, id_almacen,
             stock_actual, stock_minimo)
        SELECT
            i.id_producto,
            i.id_almacen,
            i.cantidad,
            p.stock_minimo
        FROM dbo.Inventario AS i
        INNER JOIN dbo.Productos AS p
            ON i.id_producto = p.id_producto
        WHERE i.cantidad < p.stock_minimo
          AND NOT EXISTS (
              SELECT 1
              FROM dbo.AlertasStock AS a WITH (UPDLOCK, HOLDLOCK)
              WHERE a.id_producto = i.id_producto
                AND a.id_almacen = i.id_almacen
                AND a.estado = 'Pendiente'
          );

        COMMIT TRANSACTION;

        -- 3. Mostrar alertas pendientes
        SELECT
            p.nombre_producto,
            al.nombre_almacen,
            a.stock_actual,
            a.stock_minimo,
            a.estado
        FROM dbo.AlertasStock AS a
        INNER JOIN dbo.Productos AS p
            ON a.id_producto = p.id_producto
        INNER JOIN dbo.Almacenes AS al
            ON a.id_almacen = al.id_almacen
        WHERE a.estado = 'Pendiente'
        ORDER BY p.nombre_producto;

    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO

-- Verificar que el procedimiento existe
SELECT
    name AS Nombre_Procedimiento
FROM sys.procedures
WHERE name = 'sp_GenerarAlertasStock';
