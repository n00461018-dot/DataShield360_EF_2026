USE DataShield360;
GO

UPDATE dbo.Productos
SET precio = 2801
WHERE id_producto = 1;

UPDATE dbo.Productos
SET precio = 2800
WHERE id_producto = 1;

SELECT TOP 5 *
FROM dbo.Auditoria
WHERE nombre_tabla = 'Productos'
ORDER BY id_auditoria DESC;

SELECT id_producto, nombre_producto, precio
FROM dbo.Productos
WHERE id_producto = 1;
GO