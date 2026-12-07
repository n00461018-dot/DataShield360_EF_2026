
USE DataShield360;
GO

-- 1. Verificar el stock inicial
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Inicial
FROM dbo.Inventario
WHERE id_producto = 1
  AND id_almacen = 1;

-- 2. Iniciar prueba reversible
BEGIN TRANSACTION;

BEGIN TRY
    -- Reponer 10 unidades
    EXEC dbo.sp_ReponerInventario
        @id_producto = 1,
        @id_almacen = 1,
        @cantidad = 10;

    -- Comprobar nuevo stock
    SELECT
        cantidad AS Stock_Despues
    FROM dbo.Inventario
    WHERE id_producto = 1
      AND id_almacen = 1;

    -- Revertir la reposicion
    ROLLBACK TRANSACTION;

    SELECT
        cantidad AS Stock_Restaurado
    FROM dbo.Inventario
    WHERE id_producto = 1
      AND id_almacen = 1;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;
END CATCH;
GO
