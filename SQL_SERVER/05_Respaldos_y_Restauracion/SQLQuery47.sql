
USE DataShield360;
GO

SELECT
    OBJECT_NAME(P.object_id) AS Procedimiento,
    P.name AS Parametro,
    TYPE_NAME(P.user_type_id) AS Tipo_Dato
FROM sys.parameters P
WHERE OBJECT_NAME(P.object_id) IN (
    'sp_GenerarAlertasStock',
    'sp_ProcesarVenta',
    'sp_ReponerInventario'
)
ORDER BY Procedimiento, P.parameter_id;
GO
