
USE master;
GO

SELECT
    name AS BaseDatos,
    state_desc AS Estado,
    recovery_model_desc AS ModeloRecuperacion
FROM sys.databases
WHERE name IN (
    'DataShield360',
    'DataShield360_Prueba_Cadena'
);
GO
