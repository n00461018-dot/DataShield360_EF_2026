
USE DataShield360;
GO

-- CONSULTAR PRODUCTOS EXISTENTES

SELECT
    id_producto,
    nombre_producto,
    categoria,
    precio,
    stock_minimo,
    estado
FROM dbo.Productos
ORDER BY id_producto;
GO
