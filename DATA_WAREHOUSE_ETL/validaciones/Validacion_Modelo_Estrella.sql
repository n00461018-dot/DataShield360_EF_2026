
USE DataShield360_DW;
GO

-- VALIDACION DEL MODELO ESTRELLA

SELECT
    F.id_venta_origen AS Venta,
    DF.Fecha,
    DC.razon_social AS Cliente,
    DP.nombre_producto AS Producto,
    DP.categoria AS Categoria,
    DS.nombre_sucursal AS Sucursal,
    DS.ciudad AS Ciudad,
    F.Unidades,
    F.Precio_Unitario,
    F.Importe_Bruto,
    F.Importe_Neto
FROM dbo.FactVentas F
INNER JOIN dbo.DimFecha DF
    ON F.FK_Fecha = DF.SK_Fecha
INNER JOIN dbo.DimCliente DC
    ON F.FK_Cliente = DC.SK_Cliente
INNER JOIN dbo.DimProducto DP
    ON F.FK_Producto = DP.SK_Producto
INNER JOIN dbo.DimSucursal DS
    ON F.FK_Sucursal = DS.SK_Sucursal
ORDER BY F.id_venta_origen;
GO

-- RESUMEN DE VENTAS POR SUCURSAL

SELECT
    DS.nombre_sucursal,
    SUM(F.Unidades) AS Unidades_Vendidas,
    SUM(F.Importe_Neto) AS Total_Ventas
FROM dbo.FactVentas F
INNER JOIN dbo.DimSucursal DS
    ON F.FK_Sucursal = DS.SK_Sucursal
GROUP BY DS.nombre_sucursal;
GO
