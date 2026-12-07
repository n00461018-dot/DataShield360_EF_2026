
USE DataShield360_DW;
GO

SET NOCOUNT ON;

DECLARE @Resultados TABLE (
    Repeticion INT,
    Latencia_ms DECIMAL(18,6),
    Ventas_Totales DECIMAL(18,2),
    Registros BIGINT
);

DECLARE @i INT = 1;
DECLARE @Inicio DATETIME2(7);
DECLARE @Fin DATETIME2(7);
DECLARE @Total DECIMAL(18,2);
DECLARE @Registros BIGINT;

-- Calentamiento inicial
SELECT
    @Total = SUM(Importe_Neto),
    @Registros = COUNT_BIG(*)
FROM dbo.vw_ResumenVentas;

-- Cinco repeticiones experimentales
WHILE @i <= 5
BEGIN

    SET @Inicio = SYSDATETIME();

    SELECT
        @Total = SUM(Importe_Neto),
        @Registros = COUNT_BIG(*)
    FROM dbo.vw_ResumenVentas;

    SET @Fin = SYSDATETIME();

    INSERT INTO @Resultados
    VALUES (
        @i,
        DATEDIFF_BIG(NANOSECOND, @Inicio, @Fin)
            / 1000000.0,
        @Total,
        @Registros
    );

    SET @i = @i + 1;

END;

-- Resultado de las cinco ejecuciones
SELECT *
FROM @Resultados;

-- Resumen estadistico
SELECT
    COUNT(*) AS Repeticiones,
    AVG(Latencia_ms) AS Latencia_Promedio_ms,
    MIN(Latencia_ms) AS Latencia_Minima_ms,
    MAX(Latencia_ms) AS Latencia_Maxima_ms,
    STDEV(Latencia_ms) AS Desviacion_Estandar_ms,
    MAX(Ventas_Totales) AS Ventas_Totales,
    MAX(Registros) AS Registros_Procesados
FROM @Resultados;
GO
