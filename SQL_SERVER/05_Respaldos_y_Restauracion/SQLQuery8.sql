
USE DataShield360;
GO

SELECT
    id_producto,
    nombre_producto,
    precio
FROM dbo.Productos
WHERE id_producto = 1;

SELECT TOP 5 *
FROM dbo.Auditoria
WHERE nombre_tabla = 'Productos'
ORDER BY id_auditoria DESC;
GO
