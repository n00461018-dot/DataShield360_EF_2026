
USE DataShield360;
GO

SELECT
    name AS Restriccion,
    definition AS Estados_Permitidos
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('dbo.Ventas')
  AND name = 'CK_Ventas_Estado';
