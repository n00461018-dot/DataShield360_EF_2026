
USE DataShield360;
GO

IF OBJECT_ID('dbo.VentasProcesadas', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.VentasProcesadas (
        id_venta INT NOT NULL PRIMARY KEY,
        fecha_procesamiento DATETIME2 NOT NULL
            DEFAULT SYSDATETIME(),
        usuario_bd NVARCHAR(128) NOT NULL
            DEFAULT SYSTEM_USER,
        CONSTRAINT FK_VentasProcesadas_Ventas
            FOREIGN KEY (id_venta)
            REFERENCES dbo.Ventas(id_venta)
    );
END;
GO

SELECT
    COLUMN_NAME AS Columna,
    DATA_TYPE AS Tipo_Dato
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'VentasProcesadas'
ORDER BY ORDINAL_POSITION;
