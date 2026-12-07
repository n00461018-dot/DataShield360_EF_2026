
USE msdb;
GO

SELECT
    bs.type AS TipoRespaldo,
    CONVERT(VARCHAR(MAX), bmf.physical_device_name) AS RutaCompleta
FROM dbo.backupset bs
INNER JOIN dbo.backupmediafamily bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.database_name = 'DataShield360'
ORDER BY bs.backup_finish_date DESC;
GO
