
USE DataShield360_DW;
GO

-- RANKING DE PRODUCTOS POR VENTAS

SELECT
    DP.nombre_producto AS Producto,
    DP.categoria AS Categoria,
    SUM(F.Unidades) AS Unidades_Vendidas,
    SUM(F.Importe_Neto) AS Total_Vendido,
    RANK() OVER (
        ORDER BY SUM(F.Importe_Neto) DESC
    ) AS Posicion
FROM dbo.FactVentas F
INNER JOIN dbo.DimProducto DP
    ON F.FK_Producto = DP.SK_Producto
GROUP BY
    DP.nombre_producto,
    DP.categoria
ORDER BY Total_Vendido DESC;
GO
