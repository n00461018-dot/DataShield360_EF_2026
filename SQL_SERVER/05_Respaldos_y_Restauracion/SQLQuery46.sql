
USE DataShield360;
GO

-- VERIFICAR LOS 3 PROCEDIMIENTOS ALMACENADOS

SELECT
    P.name AS Nombre_Procedimiento,
    P.create_date AS Fecha_Creacion,
    P.modify_date AS Fecha_Modificacion
FROM sys.procedures P
WHERE P.name IN (
    'sp_GenerarAlertasStock',
    'sp_ProcesarVenta',
    'sp_ReponerInventario'
)
ORDER BY P.name;
GO
