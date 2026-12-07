
USE DataShield360;
GO

SELECT
    name AS Nombre_Restriccion,
    OBJECT_NAME(parent_object_id) AS Tabla,
    definition AS Estados_Permitidos
FROM sys.check_constraints
WHERE name = 'CK_Ventas_Estado';
