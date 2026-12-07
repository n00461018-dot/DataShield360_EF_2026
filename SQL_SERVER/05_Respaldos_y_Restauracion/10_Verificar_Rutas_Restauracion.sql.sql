
USE master;
GO

SELECT
    SERVERPROPERTY('InstanceDefaultDataPath')
        AS Ruta_Archivos_Datos,
    SERVERPROPERTY('InstanceDefaultLogPath')
        AS Ruta_Archivos_Log,
    SERVERPROPERTY('InstanceDefaultBackupPath')
        AS Ruta_Respaldos;

-- Confirmar que la base de prueba no existe
SELECT
    CASE
        WHEN DB_ID('DataShield360_Restauracion') IS NULL
        THEN 'DESTINO DISPONIBLE'
        ELSE 'DESTINO YA EXISTE'
    END AS Estado_Restauracion;
