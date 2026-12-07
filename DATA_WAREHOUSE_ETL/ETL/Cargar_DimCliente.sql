
/* ==========================================
   DATASHIELD360 - ETL
   CARGA DE DIMENSION CLIENTE
   ========================================== */

USE DataShield360_DW;
GO

INSERT INTO dbo.DimCliente (
    id_cliente_origen,
    razon_social
)
SELECT
    C.id_cliente,
    C.razon_social
FROM DataShield360.dbo.Clientes C
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.DimCliente D
    WHERE D.id_cliente_origen = C.id_cliente
);
GO

-- VERIFICAR CLIENTES CARGADOS
SELECT
    SK_Cliente,
    id_cliente_origen,
    razon_social
FROM dbo.DimCliente
ORDER BY SK_Cliente;
GO

-- TOTAL DE CLIENTES
SELECT COUNT(*) AS Total_Clientes
FROM dbo.DimCliente;
GO
