
USE DataShield360_DW;
GO

-- CARGAR DIMENSION SUCURSAL

INSERT INTO dbo.DimSucursal (
    id_sucursal_origen,
    nombre_sucursal,
    ciudad
)
SELECT
    S.id_sucursal,
    S.nombre_sucursal,
    S.ciudad
FROM DataShield360.dbo.Sucursales S
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.DimSucursal D
    WHERE D.id_sucursal_origen = S.id_sucursal
);
GO

-- VERIFICAR SUCURSALES

SELECT
    SK_Sucursal,
    id_sucursal_origen,
    nombre_sucursal,
    ciudad
FROM dbo.DimSucursal
ORDER BY SK_Sucursal;
GO

-- TOTAL DE SUCURSALES

SELECT COUNT(*) AS Total_Sucursales
FROM dbo.DimSucursal;
GO
