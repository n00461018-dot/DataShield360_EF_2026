
USE master;
GO

DECLARE @carpeta NVARCHAR(4000);
DECLARE @archivo NVARCHAR(4000);
DECLARE @fecha VARCHAR(30);

-- Obtener carpeta predeterminada
SET @carpeta = CONVERT(
    NVARCHAR(4000),
    SERVERPROPERTY('InstanceDefaultBackupPath')
);

IF @carpeta IS NULL
    THROW 50020, 'No se encontro la ruta de backup.', 1;

IF RIGHT(@carpeta, 1) NOT IN ('\', '/')
    SET @carpeta = @carpeta + '\';

-- Generar nombre con fecha y hora
SET @fecha =
    CONVERT(VARCHAR(8), SYSDATETIME(), 112)
    + '_' +
    REPLACE(
        CONVERT(VARCHAR(8), SYSDATETIME(), 108),
        ':', ''
    );

SET @archivo = @carpeta
    + 'DataShield360_LOG_'
    + @fecha + '.trn';

-- Crear respaldo del log
BACKUP LOG DataShield360
TO DISK = @archivo
WITH
    CHECKSUM,
    STATS = 10;

-- Verificar archivo
RESTORE VERIFYONLY
FROM DISK = @archivo
WITH CHECKSUM;

-- Mostrar resultado
SELECT
    @archivo AS Archivo_Log,
    'Verificacion ejecutada' AS Resultado;
GO
