
USE DataShield360;
GO

SELECT
    t.name AS Tabla,
    c.name AS Columna_ID,
    CASE
        WHEN c.is_identity = 1 THEN 'SI'
        ELSE 'NO'
    END AS Es_Identity,
    CASE
        WHEN pk.column_id IS NOT NULL THEN 'SI'
        ELSE 'NO'
    END AS Es_Clave_Primaria
FROM sys.tables AS t
INNER JOIN sys.columns AS c
    ON t.object_id = c.object_id
LEFT JOIN (
    SELECT ic.object_id, ic.column_id
    FROM sys.indexes AS i
    INNER JOIN sys.index_columns AS ic
        ON i.object_id = ic.object_id
        AND i.index_id = ic.index_id
    WHERE i.is_primary_key = 1
) AS pk
    ON c.object_id = pk.object_id
    AND c.column_id = pk.column_id
WHERE c.name LIKE 'id[_]%'
ORDER BY t.name, c.column_id;
