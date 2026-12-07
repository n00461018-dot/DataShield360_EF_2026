
USE DataShield360;
GO

SELECT
    definition AS Estados_Permitidos
FROM sys.check_constraints
WHERE name = 'CK_Ventas_Estado'
  AND parent_object_id = OBJECT_ID('dbo.Ventas');
GO
