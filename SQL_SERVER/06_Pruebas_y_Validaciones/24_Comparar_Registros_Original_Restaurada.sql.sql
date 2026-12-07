USE DataShield360;
GO

SELECT
    'AlertasStock' AS Tabla,
    (SELECT COUNT(*) FROM DataShield360.dbo.AlertasStock) AS Original,
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.AlertasStock) AS Restaurada

UNION ALL

SELECT
    'Almacenes',
    (SELECT COUNT(*) FROM DataShield360.dbo.Almacenes),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Almacenes)

UNION ALL

SELECT
    'Auditoria',
    (SELECT COUNT(*) FROM DataShield360.dbo.Auditoria),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Auditoria)

UNION ALL

SELECT
    'Clientes',
    (SELECT COUNT(*) FROM DataShield360.dbo.Clientes),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Clientes)

UNION ALL

SELECT
    'DetalleVentas',
    (SELECT COUNT(*) FROM DataShield360.dbo.DetalleVentas),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.DetalleVentas)

UNION ALL

SELECT
    'Distribucion',
    (SELECT COUNT(*) FROM DataShield360.dbo.Distribucion),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Distribucion)

UNION ALL

SELECT
    'Inventario',
    (SELECT COUNT(*) FROM DataShield360.dbo.Inventario),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Inventario)

UNION ALL

SELECT
    'Productos',
    (SELECT COUNT(*) FROM DataShield360.dbo.Productos),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Productos)

UNION ALL

SELECT
    'Sucursales',
    (SELECT COUNT(*) FROM DataShield360.dbo.Sucursales),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Sucursales)

UNION ALL

SELECT
    'Ventas',
    (SELECT COUNT(*) FROM DataShield360.dbo.Ventas),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Ventas)

UNION ALL

SELECT
    'VentasProcesadas',
    (SELECT COUNT(*) FROM DataShield360.dbo.VentasProcesadas),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.VentasProcesadas)

ORDER BY Tabla;