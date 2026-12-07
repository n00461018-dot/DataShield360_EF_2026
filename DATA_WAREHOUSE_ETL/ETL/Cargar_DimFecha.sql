
USE DataShield360_DW;
GO

-- COMPLETAR ESTRUCTURA DE DIMFECHA

IF COL_LENGTH('dbo.DimFecha', 'NombreMes') IS NULL
BEGIN
    ALTER TABLE dbo.DimFecha
    ADD NombreMes VARCHAR(20) NULL;
END;
GO

IF COL_LENGTH('dbo.DimFecha', 'Semestre') IS NULL
BEGIN
    ALTER TABLE dbo.DimFecha
    ADD Semestre TINYINT NULL;
END;
GO

-- CARGAR FECHAS DESDE SQL SERVER

SET LANGUAGE Spanish;
GO

INSERT INTO dbo.DimFecha (
    SK_Fecha,
    Fecha,
    Dia,
    Mes,
    Anio,
    Trimestre,
    NombreMes,
    Semestre
)
SELECT DISTINCT
    CONVERT(INT, CONVERT(CHAR(8), CAST(V.fecha_venta AS DATE), 112)),
    CAST(V.fecha_venta AS DATE),
    DAY(V.fecha_venta),
    MONTH(V.fecha_venta),
    YEAR(V.fecha_venta),
    DATEPART(QUARTER, V.fecha_venta),
    DATENAME(MONTH, V.fecha_venta),
    CASE
        WHEN MONTH(V.fecha_venta) <= 6 THEN 1
        ELSE 2
    END
FROM DataShield360.dbo.Ventas V
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.DimFecha D
    WHERE D.Fecha = CAST(V.fecha_venta AS DATE)
);
GO

-- VERIFICAR DIMENSION FECHA

SELECT *
FROM dbo.DimFecha
ORDER BY Fecha;
GO

SELECT COUNT(*) AS Total_Fechas
FROM dbo.DimFecha;
GO
