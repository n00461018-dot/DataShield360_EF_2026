
USE DataShield360_DW;
GO

-- ANALISIS DE VENTAS POR CATEGORIA

SELECT
    DP.categoria AS Categoria,
    COUNT(DISTINCT F.id_venta_origen) AS Numero_Ventas,
    SUM(F.Unidades) AS Unidades_Vendidas,
    SUM(F.Importe_Neto) AS Total_Ventas
FROM dbo.FactVentas F
INNER JOIN dbo.DimProducto DP
    ON F.FK_Producto = DP.SK_Producto
GROUP BY DP.categoria
ORDER BY Total_Ventas DESC;
GO
