
USE DataShield360;
GO

-- IDENTIFICAR LA VENTA CONFIRMADA

SELECT
    V.id_venta,
    V.id_sucursal,
    V.estado,
    V.total,
    VP.id_venta AS Venta_Procesada
FROM dbo.Ventas V
LEFT JOIN dbo.VentasProcesadas VP
    ON V.id_venta = VP.id_venta
WHERE V.estado = 'Confirmada';
GO

-- CONSULTAR DETALLES DE LA VENTA

SELECT
    DV.id_venta,
    DV.id_producto,
    DV.cantidad
FROM dbo.DetalleVentas DV
WHERE DV.id_venta = 1;
GO

-- CONSULTAR REGISTRO DE PROCESAMIENTO

SELECT *
FROM dbo.VentasProcesadas;
GO
