
USE DataShield360;
GO

-- CONSULTAR STOCK ORIGINAL
SELECT id_inventario, id_producto, cantidad
FROM dbo.Inventario
WHERE id_inventario = 1;

-- GENERAR DOS CAMBIOS CONTROLADOS
UPDATE dbo.Inventario
SET cantidad = cantidad + 1
WHERE id_inventario = 1;

UPDATE dbo.Inventario
SET cantidad = cantidad - 1
WHERE id_inventario = 1;

-- VERIFICAR AUDITORIA
SELECT TOP 5 *
FROM dbo.Auditoria
WHERE nombre_tabla = 'Inventario'
ORDER BY id_auditoria DESC;

-- VERIFICAR STOCK FINAL
SELECT id_inventario, id_producto, cantidad
FROM dbo.Inventario
WHERE id_inventario = 1;
GO
