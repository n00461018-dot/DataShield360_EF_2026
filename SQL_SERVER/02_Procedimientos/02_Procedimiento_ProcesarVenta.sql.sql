
USE DataShield360;
GO

CREATE OR ALTER PROCEDURE dbo.sp_ProcesarVenta
    @id_venta INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @id_almacen INT;
    DECLARE @id_sucursal INT;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Validar la venta y bloquearla
        SELECT @id_sucursal = id_sucursal
        FROM dbo.Ventas WITH (UPDLOCK, HOLDLOCK)
        WHERE id_venta = @id_venta
          AND estado = 'Confirmada';

        IF @id_sucursal IS NULL
            THROW 50001,
                'La venta no existe o no esta confirmada.', 1;

        -- 2. Evitar procesamiento duplicado
        IF EXISTS (
            SELECT 1
            FROM dbo.VentasProcesadas WITH (UPDLOCK, HOLDLOCK)
            WHERE id_venta = @id_venta
        )
            THROW 50002,
                'La venta ya fue procesada.', 1;

        -- 3. Identificar el almacen
        IF (
            SELECT COUNT(*)
            FROM dbo.Almacenes
            WHERE id_sucursal = @id_sucursal
              AND estado = 'Activo'
        ) <> 1
            THROW 50003,
                'Se requiere un unico almacen activo.', 1;

        SELECT @id_almacen = id_almacen
        FROM dbo.Almacenes
        WHERE id_sucursal = @id_sucursal
          AND estado = 'Activo';

        -- 4. Verificar que existan detalles validos
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.DetalleVentas
            WHERE id_venta = @id_venta
        )
            THROW 50004,
                'La venta no tiene productos.', 1;

        IF EXISTS (
            SELECT 1
            FROM dbo.DetalleVentas
            WHERE id_venta = @id_venta
              AND cantidad <= 0
        )
            THROW 50005,
                'La venta contiene cantidades invalidas.', 1;

        -- 5. Descontar stock de forma condicional
        ;WITH ProductosVendidos AS (
            SELECT id_producto,
                   SUM(cantidad) AS cantidad_total
            FROM dbo.DetalleVentas
            WHERE id_venta = @id_venta
            GROUP BY id_producto
        )
        UPDATE i
        SET i.cantidad = i.cantidad - p.cantidad_total,
            i.fecha_actualizacion = SYSDATETIME()
        FROM dbo.Inventario AS i
        INNER JOIN ProductosVendidos AS p
            ON i.id_producto = p.id_producto
        WHERE i.id_almacen = @id_almacen
          AND i.cantidad >= p.cantidad_total;

        -- 6. Verificar que se descontaron
        -- todos los productos distintos
        IF @@ROWCOUNT <> (
            SELECT COUNT(DISTINCT id_producto)
            FROM dbo.DetalleVentas
            WHERE id_venta = @id_venta
        )
            THROW 50006,
                'Stock insuficiente o producto sin inventario.', 1;

        -- 7. Registrar procesamiento
        INSERT INTO dbo.VentasProcesadas (id_venta)
        VALUES (@id_venta);

        COMMIT TRANSACTION;

        SELECT
            @id_venta AS Venta_Procesada,
            'Procesamiento exitoso' AS Resultado;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO

-- Verificar que el procedimiento existe
SELECT
    name AS Nombre_Procedimiento,
    create_date AS Fecha_Creacion
FROM sys.procedures
WHERE name = 'sp_ProcesarVenta';
