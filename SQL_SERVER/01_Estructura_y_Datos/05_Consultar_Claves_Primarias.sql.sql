
USE DataShield360;
GO

SELECT
    t.name AS Nombre_Tabla,
    c.name AS Clave_Primaria
FROM sys.tables AS t
INNER JOIN sys.indexes AS i
    ON t.object_id = i.object_id
INNER JOIN sys.index_columns AS ic
    ON i.object_id = ic.object_id
    AND i.index_id = ic.index_id
INNER JOIN sys.columns AS c
    ON ic.object_id = c.object_id
    AND ic.column_id = c.column_id
WHERE i.is_primary_key = 1
ORDER BY t.name, ic.key_ordinal;
