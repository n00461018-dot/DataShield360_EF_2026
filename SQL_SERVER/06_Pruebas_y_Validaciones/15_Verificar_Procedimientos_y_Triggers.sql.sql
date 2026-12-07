
USE DataShield360;
GO

-- 1. Contar procedimientos almacenados
SELECT
    'Procedimientos' AS Tipo,
    COUNT(*) AS Cantidad
FROM sys.procedures
WHERE is_ms_shipped = 0

UNION ALL

-- 2. Contar triggers
SELECT
    'Triggers' AS Tipo,
    COUNT(*) AS Cantidad
FROM sys.triggers
WHERE is_ms_shipped = 0
AND parent_class = 1;
GO

-- 3. Listar procedimientos almacenados
SELECT
    name AS Nombre_Procedimiento
FROM sys.procedures
WHERE is_ms_shipped = 0
ORDER BY name;
GO

-- 4. Listar triggers existentes
SELECT
    name AS Nombre_Trigger,
    OBJECT_NAME(parent_id) AS Nombre_Tabla
FROM sys.triggers
WHERE is_ms_shipped = 0
AND parent_class = 1
ORDER BY name;
GO
