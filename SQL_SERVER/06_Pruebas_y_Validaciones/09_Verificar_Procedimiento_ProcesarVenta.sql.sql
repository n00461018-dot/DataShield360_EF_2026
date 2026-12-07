
USE DataShield360;
GO

SELECT
    p.name AS Procedimiento,
    CASE
        WHEN m.definition IS NOT NULL
        THEN 'Codigo disponible'
        ELSE 'Codigo no disponible'
    END AS Estado_Codigo,
    p.modify_date AS Ultima_Modificacion
FROM sys.procedures AS p
LEFT JOIN sys.sql_modules AS m
    ON p.object_id = m.object_id
WHERE p.object_id = OBJECT_ID('dbo.sp_ProcesarVenta');
