
USE master;
GO

RESTORE VERIFYONLY
FROM DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\DataShield360_Respaldo_Final.bak'
WITH CHECKSUM;
GO

RESTORE VERIFYONLY
FROM DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\DataShield360_DW_Respaldo_Final.bak'
WITH CHECKSUM;
GO
