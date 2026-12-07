
USE DataShield360;
GO

-- REVISAR CODIGO DEL TRIGGER DE PRODUCTOS

SELECT
    name AS Nombre_Trigger,
    OBJECT_DEFINITION(object_id) AS Codigo_Trigger
FROM sys.triggers
WHERE name = 'trg_Auditoria_Productos';
GO
