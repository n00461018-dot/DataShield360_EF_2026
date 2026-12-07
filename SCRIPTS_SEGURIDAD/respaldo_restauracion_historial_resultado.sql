
USE msdb;
GO

-- Revisar historial de respaldos
SELECT
    bs.database_name AS BaseDatos,
    CASE bs.type
        WHEN 'D' THEN 'Completo'
        WHEN 'I' THEN 'Diferencial'
        WHEN 'L' THEN 'Log'
    END AS TipoRespaldo,
    bs.backup_start_date AS FechaInicio,
    bs.backup_finish_date AS FechaFin,
    bmf.physical_device_name AS UbicacionArchivo
FROM dbo.backupset bs
INNER JOIN dbo.backupmediafamily bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.database_name = 'DataShield360'
ORDER BY bs.backup_finish_date DESC;
GO
