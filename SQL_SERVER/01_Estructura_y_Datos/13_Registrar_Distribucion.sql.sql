
USE DataShield360;
GO

INSERT INTO dbo.Distribucion
    (id_venta, direccion_entrega, ciudad_destino,
     fecha_programada, transportista,
     estado, observaciones)
SELECT
    v.id_venta,
    d.direccion_entrega,
    d.ciudad_destino,
    DATEADD(DAY, 3, SYSDATETIME()),
    d.transportista,
    'Pendiente',
    'Entrega de prueba'
FROM (VALUES
    (1, 'Lima', 'Lima', 'Transporte Lima'),
    (2, 'Arequipa', 'Arequipa', 'Transporte Sur'),
    (3, 'Trujillo', 'Trujillo', 'Transporte Norte')
) AS d(id_venta, direccion_entrega,
       ciudad_destino, transportista)
INNER JOIN dbo.Ventas AS v
    ON v.id_venta = d.id_venta
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Distribucion AS x
    WHERE x.id_venta = v.id_venta
);
GO

SELECT
    id_distribucion,
    id_venta,
    ciudad_destino,
    fecha_programada,
    transportista,
    estado
FROM dbo.Distribucion
ORDER BY id_distribucion;
