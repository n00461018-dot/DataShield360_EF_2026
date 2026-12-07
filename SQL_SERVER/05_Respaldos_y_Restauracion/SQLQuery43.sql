
USE DataShield360;
GO

SELECT TOP 1
    id_almacen,
    nombre_almacen,
    id_sucursal,
    capacidad_maxima,
    estado
FROM dbo.Almacenes
ORDER BY id_almacen;
GO
