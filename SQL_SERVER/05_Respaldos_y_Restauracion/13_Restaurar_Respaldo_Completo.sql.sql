USE master;
GO

DECLARE @archivo NVARCHAR(500);

SELECT TOP 1
    @archivo = bm.physical_device_name
FROM msdb.dbo.backupset AS bs
INNER JOIN msdb.dbo.backupmediafamily AS bm
    ON bs.media_set_id = bm.media_set_id
WHERE bs.database_name = 'DataShield360'
  AND bs.type = 'D'
ORDER BY bs.backup_finish_date DESC;

RESTORE DATABASE DataShield360_Restauracion
FROM DISK = @archivo
WITH
    MOVE 'DataShield360'
    TO 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\DataShield360_Restauracion.mdf',
    MOVE 'DataShield360_log'
    TO 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\DataShield360_Restauracion_log.ldf',
    RECOVERY,
    STATS = 10;
GO