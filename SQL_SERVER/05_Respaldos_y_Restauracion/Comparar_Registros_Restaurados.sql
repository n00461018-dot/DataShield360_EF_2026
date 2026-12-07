
USE master;
GO

SELECT
    'DataShield360' AS BaseDatos,
    t.name AS Tabla,
    SUM(p.rows) AS TotalRegistros
FROM DataShield360.sys.tables t
INNER JOIN DataShield360.sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
  AND t.name <> 'sysdiagrams'
GROUP BY t.name

UNION ALL

SELECT
    'DataShield360_Restauracion' AS BaseDatos,
    t.name AS Tabla,
    SUM(p.rows) AS TotalRegistros
FROM DataShield360_Restauracion.sys.tables t
INNER JOIN DataShield360_Restauracion.sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
  AND t.name <> 'sysdiagrams'
GROUP BY t.name

ORDER BY Tabla, BaseDatos;
GO
