
USE master;
GO

DECLARE @carpeta NVARCHAR(4000);
DECLARE @archivo NVARCHAR(4000);
DECLARE @fecha VARCHAR(20);

-- Obtener la ruta de respaldos
SET @carpeta = CONVERT(
    NVARCHAR(4000),
    SERVERPROPERTY('InstanceDefaultBackupPath')
);

IF @carpeta IS NULL
    THROW 50020, 'No se encontro la ruta de backup.', 1;

-- Asegurar la barra final
IF RIGHT(@carpeta, 1) NOT IN ('\', '/')
    SET @carpeta = @carpeta + '\';

-- Crear un nombre unico
SET @fecha = CONVERT(
    VARCHAR(20), SYSDATETIME(), 112
) + '_' + REPLACE(
    CONVERT(VARCHAR(8), SYSDATETIME(), 108),
    ':', ''
);

SET @archivo = @carpeta
    + 'DataShield360_FULL_'
    + @fecha + '.bak';

-- Realizar respaldo completo
BACKUP DATABASE DataShield360
TO DISK = @archivo
WITH
    CHECKSUM,
    STATS = 10;

-- Verificar el archivo de respaldo
RESTORE VERIFYONLY
FROM DISK = @archivo
WITH CHECKSUM;

-- Mostrar ubicacion del respaldo
SELECT
    @archivo AS Archivo_Respaldo,
    'Verificacion ejecutada' AS Resultado;
GO
