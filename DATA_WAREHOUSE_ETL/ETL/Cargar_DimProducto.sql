
USE DataShield360_DW;
GO

-- CARGAR DIMENSION PRODUCTO

INSERT INTO dbo.DimProducto (
    id_producto_origen,
    nombre_producto,
    categoria
)
SELECT
    P.id_producto,
    P.nombre_producto,
    P.categoria
FROM DataShield360.dbo.Productos P
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.DimProducto D
    WHERE D.id_producto_origen = P.id_producto
);
GO

-- VERIFICAR PRODUCTOS CARGADOS

SELECT
    SK_Producto,
    id_producto_origen,
    nombre_producto,
    categoria
FROM dbo.DimProducto
ORDER BY SK_Producto;
GO

-- TOTAL DE PRODUCTOS

SELECT COUNT(*) AS Total_Productos
FROM dbo.DimProducto;
GO
