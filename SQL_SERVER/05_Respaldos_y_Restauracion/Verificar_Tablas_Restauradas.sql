
USE DataShield360_Restauracion;
GO

SELECT
    DB_NAME() AS BaseDatos,
    COUNT(*) AS TotalTablas
FROM sys.tables
WHERE is_ms_shipped = 0;
GO

SELECT
    name AS Tabla
FROM sys.tables
WHERE is_ms_shipped = 0
ORDER BY name;
GO
