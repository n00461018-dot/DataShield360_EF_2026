
USE DataShield360;
GO

-- PRIMER CAMBIO TEMPORAL
UPDATE dbo.Almacenes
SET capacidad_maxima = 5001
WHERE id_almacen = 1;

-- RESTAURAR VALOR ORIGINAL
UPDATE dbo.Almacenes
SET capacidad_maxima = 5000
WHERE id_almacen = 1;

-- VERIFICAR AUDITORIA
SELECT TOP 5 *
FROM dbo.Auditoria
WHERE nombre_tabla = 'Almacenes'
ORDER BY id_auditoria DESC;

-- VERIFICAR DATOS FINALES
SELECT
    id_almacen,
    nombre_almacen,
    capacidad_maxima,
    estado
FROM dbo.Almacenes
WHERE id_almacen = 1;
GO
