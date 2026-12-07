
USE master;
GO

SELECT
    SERVERPROPERTY('InstanceDefaultBackupPath')
        AS Ruta_Respaldos,
    SERVERPROPERTY('Edition')
        AS Edicion_SQLServer,
    SERVERPROPERTY('ProductVersion')
        AS Version_SQLServer;
