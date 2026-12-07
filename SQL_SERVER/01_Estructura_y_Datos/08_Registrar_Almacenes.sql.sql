
USE DataShield360;
GO

INSERT INTO dbo.Almacenes
    (id_sucursal, nombre_almacen, direccion,
     capacidad_maxima, estado, fecha_registro)
SELECT
    v.id_sucursal,
    v.nombre_almacen,
    v.direccion,
    v.capacidad_maxima,
    'Activo',
    SYSDATETIME()
FROM (VALUES
    (1, 'Almacen Central Lima',
     'Lima', 5000),
    (2, 'Almacen Regional Arequipa',
     'Arequipa', 3000),
    (3, 'Almacen Regional Trujillo',
     'Trujillo', 2500)
) AS v(id_sucursal, nombre_almacen,
       direccion, capacidad_maxima)
WHERE EXISTS (
    SELECT 1
    FROM dbo.Sucursales AS s
    WHERE s.id_sucursal = v.id_sucursal
)
AND NOT EXISTS (
    SELECT 1
    FROM dbo.Almacenes AS a
    WHERE a.id_sucursal = v.id_sucursal
      AND a.nombre_almacen = v.nombre_almacen
);
GO

SELECT *
FROM dbo.Almacenes
ORDER BY id_almacen;
