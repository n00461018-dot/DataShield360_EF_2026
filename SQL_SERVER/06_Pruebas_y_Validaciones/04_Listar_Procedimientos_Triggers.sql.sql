
USE DataShield360;
GO

SELECT
    name AS Nombre_Procedimiento,
    create_date AS Fecha_Creacion,
    modify_date AS Ultima_Modificacion
FROM sys.procedures
WHERE is_ms_shipped = 0
ORDER BY name;

SELECT
    t.name AS Tabla,
    tr.name AS Nombre_Trigger,
    CASE
        WHEN tr.is_disabled = 0 THEN 'Habilitado'
        ELSE 'Deshabilitado'
    END AS Estado
FROM sys.triggers AS tr
INNER JOIN sys.tables AS t
    ON tr.parent_id = t.object_id
ORDER BY t.name, tr.name;
