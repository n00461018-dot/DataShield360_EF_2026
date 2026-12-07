
USE master;
GO

RESTORE DATABASE DataShield360_Prueba_Cadena
FROM DISK =
'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\DataShield360_FULL_20261116_234710.bak'

WITH
    MOVE 'DataShield360'
    TO 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\DataShield360_Prueba_Cadena.mdf',

    MOVE 'DataShield360_log'
    TO 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\DataShield360_Prueba_Cadena_log.ldf',

    NORECOVERY,
    STATS = 10;
GO
