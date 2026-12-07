
USE DataShield360;
GO

-- REVISAR PROCEDIMIENTO DE VENTAS

EXEC sp_help 'dbo.sp_ProcesarVenta';
GO

-- REVISAR SU CODIGO

SELECT OBJECT_DEFINITION(
    OBJECT_ID('dbo.sp_ProcesarVenta')
) AS Codigo_Procedimiento;
GO

