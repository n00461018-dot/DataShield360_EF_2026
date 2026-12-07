
USE DataShield360;
GO

-- VERIFICAR ROLES Y USUARIOS

SELECT
    R.name AS Nombre_Rol,
    U.name AS Usuario
FROM sys.database_role_members RM
INNER JOIN sys.database_principals R
    ON RM.role_principal_id = R.principal_id
INNER JOIN sys.database_principals U
    ON RM.member_principal_id = U.principal_id
ORDER BY R.name, U.name;
GO
