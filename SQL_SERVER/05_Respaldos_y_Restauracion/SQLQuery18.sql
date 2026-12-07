
USE DataShield360;
GO

-- IDENTIFICAR VENTAS PENDIENTES DE PROCESAMIENTO

SELECT
    V.id_venta,
    V.id_sucursal,
    V.estado,
    COUNT(DISTINCT DV.id_producto) AS Productos_Distintos,
    SUM(DV.cantidad) AS Unidades_Vendidas
FROM dbo.Ventas V
INNER JOIN dbo.DetalleVentas DV
    ON V.id_venta = DV.id_venta
WHERE V.estado = 'Confirmada'
AND NOT EXISTS (
    SELECT 1
    FROM dbo.VentasProcesadas VP
    WHERE VP.id_venta = V.id_venta
)
GROUP BY
    V.id_venta,
    V.id_sucursal,
    V.estado
ORDER BY V.id_venta;
GO
