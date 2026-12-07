
USE DataShield360;
GO

SELECT
    T.name AS Nombre_Trigger,
    OBJECT_NAME(T.parent_id) AS Tabla,
    T.is_disabled AS Deshabilitado,
    E.type_desc AS Operacion
FROM sys.triggers T
INNER JOIN sys.trigger_events E
    ON T.object_id = E.object_id
WHERE T.parent_class = 1
AND T.name LIKE 'trg_Auditoria%'
ORDER BY T.name, E.type_desc;
GO
