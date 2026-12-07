USE DataShield360_Restauracion;
GO

SELECT
    name AS Tabla
FROM sys.tables
ORDER BY name;
GO

SELECT
    COUNT(*) AS Total_Tablas
FROM sys.tables;
GO