
USE master;
GO

SELECT
    SERVERPROPERTY('InstanceDefaultBackupPath')
    AS Ruta_Respaldos;
GO
