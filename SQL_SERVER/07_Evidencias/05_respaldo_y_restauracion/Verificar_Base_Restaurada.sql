
USE master;
GO

SELECT
    name AS BaseDatos,
    state_desc AS Estado,
    recovery_model_desc AS ModeloRecuperacion
FROM sys.databases
WHERE name IN (
    'DataShield360',
    'DataShield360_Restauracion'
);
GO

SELECT
    DB_NAME(database_id) AS BaseDatos,
    name AS ArchivoLogico,
    physical_name AS RutaArchivo,
    type_desc AS TipoArchivo
FROM sys.master_files
WHERE database_id = DB_ID('DataShield360_Restauracion');
GO
