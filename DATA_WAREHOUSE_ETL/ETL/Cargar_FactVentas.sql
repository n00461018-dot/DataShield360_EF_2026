
USE DataShield360_DW;
GO

-- ==========================================
-- ETL: CARGA DE LA TABLA FACTVENTAS
-- ==========================================

INSERT INTO dbo.FactVentas (
    id_detalle_origen,
    id_venta_origen,
    FK_Fecha,
    FK_Cliente,
    FK_Producto,
    FK_Sucursal,
    Unidades,
    Precio_Unitario,
    Importe_Bruto,
    Importe_Neto
)
SELECT
    DV.id_detalle,
    V.id_venta,
    DF.SK_Fecha,
    DC.SK_Cliente,
    DP.SK_Producto,
    DS.SK_Sucursal,
    DV.cantidad,
    DV.precio_unitario,
    DV.cantidad * DV.precio_unitario,
    DV.subtotal
FROM DataShield360.dbo.DetalleVentas DV

INNER JOIN DataShield360.dbo.Ventas V
    ON DV.id_venta = V.id_venta

INNER JOIN dbo.DimFecha DF
    ON DF.Fecha = CAST(V.fecha_venta AS DATE)

INNER JOIN dbo.DimCliente DC
    ON DC.id_cliente_origen = V.id_cliente

INNER JOIN dbo.DimProducto DP
    ON DP.id_producto_origen = DV.id_producto

INNER JOIN dbo.DimSucursal DS
    ON DS.id_sucursal_origen = V.id_sucursal

WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.FactVentas F
    WHERE F.id_detalle_origen = DV.id_detalle
);
GO

-- VERIFICAR REGISTROS CARGADOS

SELECT *
FROM dbo.FactVentas
ORDER BY SK_FactVenta;
GO

-- TOTAL DE REGISTROS

SELECT COUNT(*) AS Total_FactVentas
FROM dbo.FactVentas;
GO

-- VALIDAR IMPORTES

SELECT
    SUM(Unidades) AS Total_Unidades,
    SUM(Importe_Bruto) AS Total_Bruto,
    SUM(Importe_Neto) AS Total_Neto
FROM dbo.FactVentas;
GO
