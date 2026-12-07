
USE DataShield360;
GO

-- 1. VENTAS POR ESTADO
SELECT
    estado,
    COUNT(*) AS Cantidad
FROM dbo.Ventas
GROUP BY estado;
GO

-- 2. TOTAL DE DETALLES DE VENTA
SELECT COUNT(*) AS Total_Detalles
FROM dbo.DetalleVentas;
GO

-- 3. VENTAS YA PROCESADAS
SELECT COUNT(*) AS Total_Procesadas
FROM dbo.VentasProcesadas;
GO

-- 4. VENTAS CONFIRMADAS
SELECT *
FROM dbo.Ventas
WHERE estado = 'Confirmada';
GO
