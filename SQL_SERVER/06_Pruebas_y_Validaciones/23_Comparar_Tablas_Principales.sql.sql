SELECT
    'Productos' AS Tabla,
    (SELECT COUNT(*) FROM DataShield360.dbo.Productos) AS Original,
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Productos) AS Restaurada
UNION ALL
SELECT
    'Inventario',
    (SELECT COUNT(*) FROM DataShield360.dbo.Inventario),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Inventario)
UNION ALL
SELECT
    'Clientes',
    (SELECT COUNT(*) FROM DataShield360.dbo.Clientes),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Clientes)
UNION ALL
SELECT
    'Ventas',
    (SELECT COUNT(*) FROM DataShield360.dbo.Ventas),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.Ventas)
UNION ALL
SELECT
    'DetalleVentas',
    (SELECT COUNT(*) FROM DataShield360.dbo.DetalleVentas),
    (SELECT COUNT(*) FROM DataShield360_Restauracion.dbo.DetalleVentas)
ORDER BY Tabla;