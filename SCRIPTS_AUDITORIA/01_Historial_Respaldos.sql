
USE msdb;
GO

SELECT
    bs.database_name AS BaseDatos,
    CASE bs.type
        WHEN 'D' THEN 'Completo'
        WHEN 'I' THEN 'Diferencial'
        WHEN 'L' THEN 'Log'
        ELSE 'Otro'
    END AS TipoRespaldo,
    bs.backup_start_date AS FechaInicio,
    bs.backup_finish_date AS FechaFin,
    bs.backup_size / 1048576.0 AS Tamano_MB,
    bmf.physical_device_name AS UbicacionArchivo
FROM dbo.backupset bs
INNER JOIN dbo.backupmediafamily bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.database_name = 'DataShield360'
ORDER BY bs.backup_finish_date DESC;
GO
