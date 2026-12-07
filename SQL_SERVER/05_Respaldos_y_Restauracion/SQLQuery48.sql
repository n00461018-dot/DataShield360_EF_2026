
USE DataShield360;
GO

-- VERIFICAR STOCK ANTES
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Anterior
FROM dbo.Inventario
WHERE id_producto = 1
AND id_almacen = 1;
GO

-- EJECUTAR REPOSICION
EXEC dbo.sp_ReponerInventario
    @id_producto = 1,
    @id_almacen = 1,
    @cantidad = 5;
GO

-- VERIFICAR STOCK DESPUES
SELECT
    id_producto,
    id_almacen,
    cantidad AS Stock_Final
FROM dbo.Inventario
WHERE id_producto = 1
AND id_almacen = 1;
GO
