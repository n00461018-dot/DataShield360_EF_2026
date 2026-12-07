
USE DataShield360;
GO

-- REVISAR PERMISOS DE LOS ROLES

SELECT
    dp.name AS NombreRol,
    p.permission_name AS Permiso,
    p.state_desc AS EstadoPermiso,
    p.class_desc AS Ambito
FROM sys.database_permissions p
INNER JOIN sys.database_principals dp
    ON p.grantee_principal_id = dp.principal_id
WHERE dp.name IN (
    'rol_administrador',
    'rol_analista',
    'rol_operativo'
)
ORDER BY dp.name, p.permission_name;
GO
