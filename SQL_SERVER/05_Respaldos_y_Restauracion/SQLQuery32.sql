
USE DataShield360;
GO

SELECT
    T.name AS Nombre_Trigger,
    OBJECT_NAME(T.parent_id) AS Tabla_Asociada,
    T.is_disabled AS Deshabilitado,
    M.definition AS Codigo_Trigger
FROM sys.triggers T
INNER JOIN sys.sql_modules M
    ON T.object_id = M.object_id
WHERE T.parent_class = 1
ORDER BY T.name;
GO
