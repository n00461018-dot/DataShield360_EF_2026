
USE DataShield360;
GO

INSERT INTO dbo.Ventas
    (id_cliente, id_sucursal, fecha_venta,
     total, estado)
SELECT
    v.id_cliente,
    v.id_sucursal,
    SYSDATETIME(),
    v.total,
    'Registrada'
FROM (VALUES
    (1, 1, 2800.00),
    (2, 2, 950.00),
    (3, 3, 180.00)
) AS v(id_cliente, id_sucursal, total)
WHERE EXISTS (
    SELECT 1
    FROM dbo.Clientes AS c
    WHERE c.id_cliente = v.id_cliente
)
AND EXISTS (
    SELECT 1
    FROM dbo.Sucursales AS s
    WHERE s.id_sucursal = v.id_sucursal
);
GO

SELECT
    id_venta,
    id_cliente,
    id_sucursal,
    fecha_venta,
    total,
    estado
FROM dbo.Ventas
ORDER BY id_venta;
