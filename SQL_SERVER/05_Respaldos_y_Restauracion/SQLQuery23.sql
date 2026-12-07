
USE DataShield360;
GO

-- VERIFICAR INVENTARIO DEL PRODUCTO 1

SELECT
    id_producto,
    id_almacen,
    cantidad,
    fecha_actualizacion
FROM dbo.Inventario
WHERE id_producto = 1;
GO

-- VERIFICAR QUE SIGUE EXISTIENDO UN SOLO PROCESAMIENTO

SELECT
    id_venta,
    COUNT(*) AS Veces_Procesada
FROM dbo.VentasProcesadas
WHERE id_venta = 1
GROUP BY id_venta;
GO
