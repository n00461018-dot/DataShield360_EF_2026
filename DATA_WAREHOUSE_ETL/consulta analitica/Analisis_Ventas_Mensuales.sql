
USE DataShield360_DW;
GO

-- EVOLUCION DE VENTAS POR MES

SELECT
    DF.Anio,
    DF.Mes,
    DF.NombreMes,
    SUM(F.Unidades) AS Unidades_Vendidas,
    SUM(F.Importe_Neto) AS Ventas_Netas
FROM dbo.FactVentas F
INNER JOIN dbo.DimFecha DF
    ON F.FK_Fecha = DF.SK_Fecha
GROUP BY
    DF.Anio,
    DF.Mes,
    DF.NombreMes
ORDER BY
    DF.Anio,
    DF.Mes;
GO
