
USE master;
GO

DECLARE @carpeta NVARCHAR(4000);
DECLARE @archivo NVARCHAR(4000);
DECLARE @fecha VARCHAR(20);

SET @carpeta = CONVERT(
    NVARCHAR(4000),
    SERVERPROPERTY('InstanceDefaultBackupPath')
);

IF @carpeta IS NULL
    THROW 50020, 'No existe ruta de respaldos.', 1;

IF RIGHT(@carpeta, 1) NOT IN ('\', '/')
    SET @carpeta = @carpeta + '\';

SET @fecha =
    CONVERT(VARCHAR(8), SYSDATETIME(), 112)
    + '_' +
    REPLACE(
        CONVERT(VARCHAR(8), SYSDATETIME(), 108),
        ':', ''
    );

SET @archivo = @carpeta
    + 'DataShield360_DIFF_'
    + @fecha + '.bak';

-- Crear respaldo diferencial
BACKUP DATABASE DataShield360
TO DISK = @archivo
WITH
    DIFFERENTIAL,
    CHECKSUM,
    STATS = 10;

-- Verificar el respaldo
RESTORE VERIFYONLY
FROM DISK = @archivo
WITH CHECKSUM;

-- Mostrar archivo
SELECT
    @archivo AS Archivo_Diferencial,
    'Verificacion ejecutada' AS Resultado;
GO
