
USE DataShield360;
GO

SELECT
    CASE
        WHEN definition LIKE '%Registrada%'
        THEN 'SI' ELSE 'NO'
    END AS Registrada,
    CASE
        WHEN definition LIKE '%Confirmada%'
        THEN 'SI' ELSE 'NO'
    END AS Confirmada,
    CASE
        WHEN definition LIKE '%Procesada%'
        THEN 'SI' ELSE 'NO'
    END AS Procesada,
    CASE
        WHEN definition LIKE '%Anulada%'
        THEN 'SI' ELSE 'NO'
    END AS Anulada
FROM sys.check_constraints
WHERE name = 'CK_Ventas_Estado'
  AND parent_object_id = OBJECT_ID('dbo.Ventas');
