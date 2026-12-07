
USE master;
GO

SELECT
    name AS Nombre_Logico,
    type_desc AS Tipo_Archivo,
    physical_name AS Ruta_Actual
FROM sys.master_files
WHERE database_id = DB_ID('DataShield360')
ORDER BY file_id;
