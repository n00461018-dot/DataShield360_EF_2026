-- DATASHIELD360 | Vistas para Power BI | Avance parcial
-- Ejecutar en SSMS contra la base ORIGINAL, no DataShield360_Prueba.
USE DataShield360;
GO
CREATE OR ALTER VIEW dbo.vw_PBI_Ventas AS
SELECT
    v.id_venta,
    CAST(v.fecha_venta AS date) AS FechaVenta,
    v.estado AS EstadoVenta,
    v.id_sucursal,
    s.nombre_sucursal AS Sucursal,
    s.ciudad AS Ciudad,
    v.id_cliente,
    v.total AS TotalVenta
FROM dbo.Ventas AS v
LEFT JOIN dbo.Sucursales AS s ON s.id_sucursal = v.id_sucursal;
GO
CREATE OR ALTER VIEW dbo.vw_PBI_DetalleVentas AS
SELECT
    d.id_detalle,
    d.id_venta,
    d.id_producto,
    p.nombre_producto AS Producto,
    p.categoria AS Categoria,
    d.cantidad AS CantidadVendida,
    d.precio_unitario AS PrecioUnitario,
    CAST(d.cantidad * d.precio_unitario AS decimal(18,2)) AS ImporteDetalle
FROM dbo.DetalleVentas AS d
INNER JOIN dbo.Productos AS p ON p.id_producto = d.id_producto;
GO
CREATE OR ALTER VIEW dbo.vw_PBI_Inventario AS
SELECT
    i.id_inventario,
    i.id_producto,
    p.nombre_producto AS Producto,
    p.categoria AS Categoria,
    i.id_almacen,
    a.nombre_almacen AS Almacen,
    a.id_sucursal,
    i.cantidad AS StockActual,
    p.stock_minimo AS StockMinimo,
    CASE WHEN i.cantidad < p.stock_minimo THEN 'Bajo' ELSE 'Normal' END AS EstadoStock
FROM dbo.Inventario AS i
INNER JOIN dbo.Productos AS p ON p.id_producto = i.id_producto
INNER JOIN dbo.Almacenes AS a ON a.id_almacen = i.id_almacen;
GO
CREATE OR ALTER VIEW dbo.vw_PBI_Alertas AS
SELECT
    a.id_producto,
    p.nombre_producto AS Producto,
    a.id_almacen,
    al.nombre_almacen AS Almacen,
    a.stock_actual AS StockAlerta,
    a.stock_minimo AS MinimoAlerta,
    a.estado AS EstadoAlerta
FROM dbo.AlertasStock AS a
INNER JOIN dbo.Productos AS p ON p.id_producto = a.id_producto
INNER JOIN dbo.Almacenes AS al ON al.id_almacen = a.id_almacen;
GO
-- Comprobar que las vistas devuelven datos, incluso si alguna está vacía.
SELECT 'Ventas' AS Vista, COUNT(*) AS Registros FROM dbo.vw_PBI_Ventas
UNION ALL SELECT 'DetalleVentas', COUNT(*) FROM dbo.vw_PBI_DetalleVentas
UNION ALL SELECT 'Inventario', COUNT(*) FROM dbo.vw_PBI_Inventario
UNION ALL SELECT 'Alertas', COUNT(*) FROM dbo.vw_PBI_Alertas;
GO
