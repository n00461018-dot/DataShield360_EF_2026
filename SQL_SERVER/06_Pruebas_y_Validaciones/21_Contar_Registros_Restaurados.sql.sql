USE DataShield360_Restauracion;
GO

SELECT 'AlertasStock' AS Tabla, COUNT(*) AS Registros FROM AlertasStock
UNION ALL
SELECT 'Almacenes', COUNT(*) FROM Almacenes
UNION ALL
SELECT 'Auditoria', COUNT(*) FROM Auditoria
UNION ALL
SELECT 'Clientes', COUNT(*) FROM Clientes
UNION ALL
SELECT 'DetalleVentas', COUNT(*) FROM DetalleVentas
UNION ALL
SELECT 'Distribucion', COUNT(*) FROM Distribucion
UNION ALL
SELECT 'Inventario', COUNT(*) FROM Inventario
UNION ALL
SELECT 'Productos', COUNT(*) FROM Productos
UNION ALL
SELECT 'Sucursales', COUNT(*) FROM Sucursales
UNION ALL
SELECT 'Ventas', COUNT(*) FROM Ventas
UNION ALL
SELECT 'VentasProcesadas', COUNT(*) FROM VentasProcesadas
ORDER BY Tabla;