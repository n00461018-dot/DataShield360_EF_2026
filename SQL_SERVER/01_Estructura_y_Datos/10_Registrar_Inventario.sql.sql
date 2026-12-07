
USE DataShield360;
GO

INSERT INTO dbo.Inventario
    (id_producto, id_almacen, cantidad,
     fecha_actualizacion)
SELECT
    p.id_producto,
    a.id_almacen,
    v.cantidad,
    SYSDATETIME()
FROM (VALUES
    (1, 1, 20),
    (2, 1, 30),
    (3, 1, 50),
    (4, 1, 60),
    (5, 2, 15),
    (6, 2, 25),
    (7, 3, 80),
    (8, 3, 20)
) AS v(id_producto, id_almacen, cantidad)
INNER JOIN dbo.Productos AS p
    ON p.id_producto = v.id_producto
INNER JOIN dbo.Almacenes AS a
    ON a.id_almacen = v.id_almacen
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Inventario AS i
    WHERE i.id_producto = v.id_producto
      AND i.id_almacen = v.id_almacen
);
GO

SELECT
    i.id_inventario,
    p.nombre_producto,
    a.nombre_almacen,
    i.cantidad
FROM dbo.Inventario AS i
INNER JOIN dbo.Productos AS p
    ON i.id_producto = p.id_producto
INNER JOIN dbo.Almacenes AS a
    ON i.id_almacen = a.id_almacen
ORDER BY i.id_inventario;
