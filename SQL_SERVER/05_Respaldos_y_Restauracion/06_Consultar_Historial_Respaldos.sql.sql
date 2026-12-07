
USE msdb;
GO

SELECT
    bs.database_name AS Base_Datos,
    CASE bs.type
        WHEN 'D' THEN 'Completo'
        WHEN 'I' THEN 'Diferencial'
        WHEN 'L' THEN 'Log'
        ELSE bs.type
    END AS Tipo_Respaldo,
    bs.backup_start_date AS Fecha_Inicio,
    bs.backup_finish_date AS Fecha_Finalizacion,
    bmf.physical_device_name AS Ruta_Archivo,
    bs.is_copy_only AS Es_Copia_Independiente,
    bs.checkpoint_lsn AS Checkpoint_LSN,
    bs.database_backup_lsn AS Base_LSN
FROM dbo.backupset AS bs
INNER JOIN dbo.backupmediafamily AS bmf
    ON bs.media_set_id = bmf.media_set_id
WHERE bs.database_name = 'DataShield360'
ORDER BY bs.backup_finish_date DESC;
