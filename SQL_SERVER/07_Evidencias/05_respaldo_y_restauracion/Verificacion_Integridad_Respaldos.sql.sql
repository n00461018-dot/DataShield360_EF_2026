
USE master;
GO

-- 1. Verificar respaldo completo
RESTORE VERIFYONLY
FROM DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\DataShield360_FULL_20261116_234710.bak';
GO

-- 2. Verificar respaldo diferencial
RESTORE VERIFYONLY
FROM DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\DataShield360_DIFF_20261116_234803.bak';
GO

-- 3. Verificar respaldo del log
RESTORE VERIFYONLY
FROM DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\DataShield360_LOG_20261116_234844.trn';
GO
