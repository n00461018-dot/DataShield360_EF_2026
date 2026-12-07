
USE master;
GO

-- 1. Comprobar que no exista la base de prueba
SELECT
    CASE
        WHEN DB_ID('DataShield360_Restauracion') IS NULL
        THEN 'Disponible para restaurar'
        ELSE 'La base ya existe: no restaurar encima'
    END AS Estado_Destino;

-- 2. Comprobar la base diferencial
SELECT
    d.backup_set_id AS ID_Diferencial,
    f.backup_set_id AS ID_Completo,
    CASE
        WHEN d.differential_base_lsn = f.checkpoint_lsn
        THEN 'Base diferencial compatible'
        ELSE 'Revisar compatibilidad'
    END AS Compatibilidad
FROM msdb.dbo.backupset AS d
CROSS JOIN msdb.dbo.backupset AS f
WHERE d.backup_set_id = 2
  AND f.backup_set_id = 1
  AND d.database_name = 'DataShield360'
  AND f.database_name = 'DataShield360';

-- 3. Comprobar continuidad del log
SELECT
    l.backup_set_id AS ID_Log,
    l.first_lsn AS Primer_LSN,
    l.last_lsn AS Ultimo_LSN,
    d.last_lsn AS Ultimo_LSN_Diferencial
FROM msdb.dbo.backupset AS l
CROSS JOIN msdb.dbo.backupset AS d
WHERE l.backup_set_id = 3
  AND d.backup_set_id = 2
  AND l.database_name = 'DataShield360'
  AND d.database_name = 'DataShield360';
