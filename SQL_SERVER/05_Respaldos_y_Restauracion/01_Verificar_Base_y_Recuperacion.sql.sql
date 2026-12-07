
USE master;
GO

SELECT
    name AS Base_Datos,
    recovery_model_desc AS Modelo_Recuperacion,
    state_desc AS Estado
FROM sys.databases
WHERE name = 'DataShield360';
