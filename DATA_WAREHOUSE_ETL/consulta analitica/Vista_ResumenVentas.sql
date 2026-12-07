
USE DataShield360_DW;
GO

CREATE OR ALTER VIEW dbo.vw_ResumenVentas
AS
SELECT
    F.id_venta_origen AS ID_Venta,
    DF.Fecha,
    DF.Anio,
    DF.Mes,
    DF.NombreMes,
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
    ON F.FK_Sucursal = DS.SK_Sucursal;
GO

-- VERIFICAR LA VISTA

SELECT *
FROM dbo.vw_ResumenVentas;
GO

SELECT COUNT(*) AS Total_Registros
FROM dbo.vw_ResumenVentas;
GO

