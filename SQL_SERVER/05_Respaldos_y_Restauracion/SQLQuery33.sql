
USE DataShield360;
GO

SELECT
    T.name AS Nombre_Trigger,
    OBJECT_NAME(T.parent_id) AS Tabla,
    E.type_desc AS Tipo_Evento,
    T.is_disabled AS Deshabilitado
FROM sys.triggers T
INNER JOIN sys.trigger_events E
    ON T.object_id = E.object_id
WHERE T.parent_class = 1
ORDER BY T.name, E.type_desc;
GO
