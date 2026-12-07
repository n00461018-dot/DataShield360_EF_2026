
USE DataShield360;
GO

IF OBJECT_ID('dbo.AlertasStock', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.AlertasStock (
        id_alerta INT IDENTITY(1,1) PRIMARY KEY,
        id_producto INT NOT NULL,
        id_almacen INT NOT NULL,
        stock_actual INT NOT NULL,
        stock_minimo INT NOT NULL,
        fecha_alerta DATETIME2 NOT NULL
            DEFAULT SYSDATETIME(),
        estado VARCHAR(20) NOT NULL
            DEFAULT 'Pendiente',

        CONSTRAINT FK_Alertas_Productos
            FOREIGN KEY (id_producto)
            REFERENCES dbo.Productos(id_producto),

        CONSTRAINT FK_Alertas_Almacenes
            FOREIGN KEY (id_almacen)
            REFERENCES dbo.Almacenes(id_almacen),

        CONSTRAINT CK_Alertas_Stock
            CHECK (stock_actual >= 0 AND stock_minimo >= 0),

        CONSTRAINT CK_Alertas_Estado
            CHECK (estado IN ('Pendiente', 'Resuelta'))
    );
END;
GO

-- Evitar alertas pendientes duplicadas
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'UX_AlertasStock_Pendiente'
      AND object_id = OBJECT_ID('dbo.AlertasStock')
)
BEGIN
    CREATE UNIQUE INDEX UX_AlertasStock_Pendiente
    ON dbo.AlertasStock(id_producto, id_almacen)
    WHERE estado = 'Pendiente';
END;
GO

-- Verificar la tabla
SELECT
    TABLE_NAME AS Tabla,
    COUNT(*) AS Columnas
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'AlertasStock'
GROUP BY TABLE_NAME;
