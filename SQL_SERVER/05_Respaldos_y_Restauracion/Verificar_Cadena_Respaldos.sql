
USE msdb;
GO

SELECT
    database_name AS BaseDatos,
    CASE type
        WHEN 'D' THEN 'Completo'
        WHEN 'I' THEN 'Diferencial'
        WHEN 'L' THEN 'Log'
    END AS TipoRespaldo,
    backup_start_date AS FechaInicio,
    backup_finish_date AS FechaFin,
    first_lsn,
    last_lsn,
    checkpoint_lsn,
    database_backup_lsn
FROM dbo.backupset
WHERE database_name = 'DataShield360'
ORDER BY backup_start_date;
GO