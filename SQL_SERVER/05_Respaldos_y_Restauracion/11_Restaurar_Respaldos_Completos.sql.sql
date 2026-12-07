
USE master;
GO

SET NOCOUNT ON;

DECLARE @full NVARCHAR(4000);
DECLARE @diff NVARCHAR(4000);
DECLARE @log NVARCHAR(4000);
DECLARE @datos NVARCHAR(4000);
DECLARE @logs NVARCHAR(4000);
DECLARE @sql NVARCHAR(MAX);

BEGIN TRY

    -- 1. Proteger la base original y el destino
    IF DB_ID('DataShield360') IS NULL
        THROW 50021, 'No existe la base original.', 1;

    IF DB_ID('DataShield360_Restauracion') IS NOT NULL
        THROW 50022, 'La base de prueba ya existe.', 1;

    -- 2. Obtener respaldos del historial
    SELECT @full = bmf.physical_device_name
    FROM msdb.dbo.backupset AS bs
    JOIN msdb.dbo.backupmediafamily AS bmf
        ON bs.media_set_id = bmf.media_set_id
    WHERE bs.backup_set_id = 1
      AND bs.database_name = 'DataShield360'
      AND bs.type = 'D';

    SELECT @diff = bmf.physical_device_name
    FROM msdb.dbo.backupset AS bs
    JOIN msdb.dbo.backupmediafamily AS bmf
        ON bs.media_set_id = bmf.media_set_id
    WHERE bs.backup_set_id = 2
      AND bs.database_name = 'DataShield360'
      AND bs.type = 'I';

    SELECT @log = bmf.physical_device_name
    FROM msdb.dbo.backupset AS bs
    JOIN msdb.dbo.backupmediafamily AS bmf
        ON bs.media_set_id = bmf.media_set_id
    WHERE bs.backup_set_id = 3
      AND bs.database_name = 'DataShield360'
      AND bs.type = 'L';

    IF @full IS NULL OR @diff IS NULL OR @log IS NULL
        THROW 50023, 'Faltan archivos de respaldo.', 1;

    -- 3. Obtener directorios
    SET @datos = CONVERT(NVARCHAR(4000),
        SERVERPROPERTY('InstanceDefaultDataPath'));

    SET @logs = CONVERT(NVARCHAR(4000),
        SERVERPROPERTY('InstanceDefaultLogPath'));

    IF @datos IS NULL OR @logs IS NULL
        THROW 50024, 'No se encontraron directorios.', 1;

    IF RIGHT(@datos, 1) <> '\'
        SET @datos = @datos + '\';

    IF RIGHT(@logs, 1) <> '\'
        SET @logs = @logs + '\';

    -- 4. Restaurar respaldo completo
    SET @sql = N'
    RESTORE DATABASE DataShield360_Restauracion
    FROM DISK = N''' + REPLACE(@full,'''','''''') + N'''
    WITH
        MOVE N''DataShield360'' TO N'''
            + REPLACE(@datos,'''','''''')
            + N'DataShield360_Restauracion.mdf'',
        MOVE N''DataShield360_log'' TO N'''
            + REPLACE(@logs,'''','''''')
            + N'DataShield360_Restauracion_log.ldf'',
        NORECOVERY,
        CHECKSUM,
        STATS = 10;';

    EXEC sys.sp_executesql @sql;

    -- 5. Restaurar diferencial
    SET @sql = N'
    RESTORE DATABASE DataShield360_Restauracion
    FROM DISK = N''' + REPLACE(@diff,'''','''''') + N'''
    WITH NORECOVERY, CHECKSUM, STATS = 10;';

    EXEC sys.sp_executesql @sql;

    -- 6. Restaurar log y recuperar base
    SET @sql = N'
    RESTORE LOG DataShield360_Restauracion
    FROM DISK = N''' + REPLACE(@log,'''','''''') + N'''
    WITH RECOVERY, CHECKSUM, STATS = 10;';

    EXEC sys.sp_executesql @sql;

    -- 7. Mostrar el resultado
    SELECT
        name AS Base_Datos,
        state_desc AS Estado
    FROM sys.databases
    WHERE name IN (
        'DataShield360',
        'DataShield360_Restauracion'
    );

END TRY
BEGIN CATCH
    SELECT
        ERROR_NUMBER() AS Numero_Error,
        ERROR_MESSAGE() AS Mensaje_Error;
END CATCH;
GO
