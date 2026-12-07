
USE DataShield360;
GO

DECLARE @razon_original VARCHAR(255);

-- Guardar razon social original
SELECT @razon_original = razon_social
FROM dbo.Clientes
WHERE id_cliente = 1;

-- PRIMER CAMBIO TEMPORAL
UPDATE dbo.Clientes
SET razon_social = @razon_original + ' - PRUEBA'
WHERE id_cliente = 1;

-- RESTAURAR VALOR ORIGINAL
UPDATE dbo.Clientes
SET razon_social = @razon_original
WHERE id_cliente = 1;

-- COMPROBAR AUDITORIA
SELECT TOP 5 *
FROM dbo.Auditoria
WHERE nombre_tabla = 'Clientes'
ORDER BY id_auditoria DESC;

-- COMPROBAR DATOS FINALES
SELECT id_cliente, razon_social
FROM dbo.Clientes
WHERE id_cliente = 1;
GO
