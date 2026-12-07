
USE DataShield360_DW;
GO

SELECT 'DimCliente' AS Tabla,
       COUNT(*) AS Registros
FROM dbo.DimCliente

UNION ALL

SELECT 'DimProducto',
       COUNT(*)
FROM dbo.DimProducto

UNION ALL

SELECT 'DimSucursal',
       COUNT(*)
FROM dbo.DimSucursal

UNION ALL

SELECT 'DimFecha',
       COUNT(*)
FROM dbo.DimFecha

UNION ALL

SELECT 'FactVentas',
       COUNT(*)
FROM dbo.FactVentas;
GO
