
USE DataShield360_DW;
GO

-- CALCULO DEL TICKET PROMEDIO

SELECT
    COUNT(DISTINCT id_venta_origen) AS Numero_Ventas,
    SUM(Importe_Neto) AS Ventas_Netas,
    CAST(
        SUM(Importe_Neto) * 1.0 /
        NULLIF(COUNT(DISTINCT id_venta_origen), 0)
        AS DECIMAL(12,2)
    ) AS Ticket_Promedio
FROM dbo.FactVentas;
GO
