
USE DataShield360;
GO

INSERT INTO dbo.Productos
    (nombre_producto, descripcion, categoria,
     precio, stock_minimo, estado, fecha_registro)
SELECT
    p.nombre_producto,
    p.descripcion,
    p.categoria,
    p.precio,
    p.stock_minimo,
    'Activo',
    SYSDATETIME()
FROM (VALUES
    ('Laptop Lenovo', 'Laptop para oficina',
     'Tecnologia', 2800.00, 5),
    ('Monitor Samsung 24', 'Monitor LED de 24 pulgadas',
     'Tecnologia', 650.00, 8),
    ('Teclado Logitech', 'Teclado USB',
     'Accesorios', 85.00, 10),
    ('Mouse inalambrico', 'Mouse optico',
     'Accesorios', 55.00, 15),
    ('Impresora Epson', 'Impresora multifuncional',
     'Tecnologia', 950.00, 5),
    ('Disco SSD 1TB', 'Unidad de estado solido',
     'Almacenamiento', 320.00, 10),
    ('Memoria USB 64GB', 'Memoria portatil',
     'Almacenamiento', 45.00, 20),
    ('Router TP-Link', 'Router inalambrico',
     'Redes', 180.00, 8)
) AS p(nombre_producto, descripcion, categoria,
       precio, stock_minimo)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Productos AS x
    WHERE x.nombre_producto = p.nombre_producto
);
GO

SELECT
    id_producto,
    nombre_producto,
    categoria,
    precio,
    stock_minimo,
    estado
FROM dbo.Productos
ORDER BY id_producto;
