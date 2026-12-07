
USE DataShield360;
GO

-- VERIFICAR PERMISOS DE LOS ROLES

SELECT
    P.name AS Nombre_Rol,
    DP.permission_name AS Permiso,
    DP.state_desc AS Estado_Permiso,
    DP.class_desc AS Tipo_Objeto
FROM sys.database_permissions DP
INNER JOIN sys.database_principals P
    ON DP.grantee_principal_id = P.principal_id
WHERE P.name IN (
    'rol_administrador',
    'rol_analista',
    'rol_operativo'
)
ORDER BY P.name, DP.permission_name;
GO
