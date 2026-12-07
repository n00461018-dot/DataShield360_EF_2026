
USE DataShield360;
GO

SELECT
    t.name AS Nombre_Tabla,
    SUM(p.rows) AS Cantidad_Registros
FROM sys.tables AS t
INNER JOIN sys.partitions AS p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY t.name;
