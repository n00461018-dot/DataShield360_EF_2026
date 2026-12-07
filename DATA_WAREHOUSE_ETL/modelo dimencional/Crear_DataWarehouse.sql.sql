
/* ==========================================
   DATASHIELD360 - DATA WAREHOUSE
   Creacion del modelo dimensional
   ========================================== */

IF DB_ID('DataShield360_DW') IS NULL
BEGIN
    CREATE DATABASE DataShield360_DW;
END;
GO

USE DataShield360_DW;
GO

-- 1. DIMENSION FECHA
IF OBJECT_ID('dbo.DimFecha', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimFecha (
        SK_Fecha INT PRIMARY KEY,
        Fecha DATE NOT NULL UNIQUE,
        Dia INT NOT NULL,
        Mes INT NOT NULL,
        Anio INT NOT NULL,
        Trimestre INT NOT NULL
    );
END;
GO

-- 2. DIMENSION CLIENTE
IF OBJECT_ID('dbo.DimCliente', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimCliente (
        SK_Cliente INT IDENTITY(1,1) PRIMARY KEY,
        id_cliente_origen INT NOT NULL UNIQUE,
        razon_social VARCHAR(150) NOT NULL
    );
END;
GO

-- 3. DIMENSION PRODUCTO
IF OBJECT_ID('dbo.DimProducto', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimProducto (
        SK_Producto INT IDENTITY(1,1) PRIMARY KEY,
        id_producto_origen INT NOT NULL UNIQUE,
        nombre_producto VARCHAR(150) NOT NULL,
        categoria VARCHAR(100) NOT NULL
    );
END;
GO

-- 4. DIMENSION SUCURSAL
IF OBJECT_ID('dbo.DimSucursal', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DimSucursal (
        SK_Sucursal INT IDENTITY(1,1) PRIMARY KEY,
        id_sucursal_origen INT NOT NULL UNIQUE,
        nombre_sucursal VARCHAR(150) NOT NULL,
        ciudad VARCHAR(100) NOT NULL
    );
END;
GO

-- 5. TABLA DE HECHOS
IF OBJECT_ID('dbo.FactVentas', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.FactVentas (
        SK_FactVenta BIGINT IDENTITY(1,1) PRIMARY KEY,

        id_detalle_origen INT NOT NULL UNIQUE,
        id_venta_origen INT NOT NULL,

        FK_Fecha INT NOT NULL,
        FK_Cliente INT NOT NULL,
        FK_Producto INT NOT NULL,
        FK_Sucursal INT NOT NULL,

        Unidades INT NOT NULL,
        Precio_Unitario DECIMAL(12,2) NOT NULL,
        Importe_Bruto DECIMAL(14,2) NOT NULL,
        Importe_Neto DECIMAL(14,2) NOT NULL,

        CONSTRAINT FK_Fact_Fecha
        FOREIGN KEY (FK_Fecha)
        REFERENCES dbo.DimFecha(SK_Fecha),

        CONSTRAINT FK_Fact_Cliente
        FOREIGN KEY (FK_Cliente)
        REFERENCES dbo.DimCliente(SK_Cliente),

        CONSTRAINT FK_Fact_Producto
        FOREIGN KEY (FK_Producto)
        REFERENCES dbo.DimProducto(SK_Producto),

        CONSTRAINT FK_Fact_Sucursal
        FOREIGN KEY (FK_Sucursal)
        REFERENCES dbo.DimSucursal(SK_Sucursal)
    );
END;
GO

-- VERIFICAR TABLAS CREADAS
SELECT
    TABLE_NAME AS Tabla_Creada
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO