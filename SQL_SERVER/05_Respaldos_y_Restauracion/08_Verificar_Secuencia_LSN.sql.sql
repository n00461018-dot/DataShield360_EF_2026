
USE msdb;
GO

SELECT
    bs.backup_set_id AS ID_Respaldo,
    CASE bs.type
        WHEN 'D' THEN 'Completo'
        WHEN 'I' THEN 'Diferencial'
        WHEN 'L' THEN 'Log'
    END AS Tipo_Respaldo,
    bs.backup_finish_date AS Fecha,
    bmf.physical_device_name AS Archivo,
    bs.first_lsn AS Primer_LSN,
    bs.last_lsn AS Ultimo_LSN,
    bs.checkpoint_lsn AS Checkpoint_LSN,
    bs.database_backup_lsn AS Base_LSN,
    bs.differential_base_lsn AS Diferencial_Base_LSN
FROM dbo.backupset AS bs
INNER JOIN dbo.backupmediafamily AS bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.database_name = 'DataShield360'
ORDER BY bs.backup_finish_date;
