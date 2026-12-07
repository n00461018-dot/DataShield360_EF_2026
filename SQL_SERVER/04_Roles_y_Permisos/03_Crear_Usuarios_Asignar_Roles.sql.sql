
USE DataShield360;
GO

-- Crear usuarios de laboratorio
IF DATABASE_PRINCIPAL_ID('usr_admin_prueba') IS NULL
    CREATE USER usr_admin_prueba WITHOUT LOGIN;

IF DATABASE_PRINCIPAL_ID('usr_analista_prueba') IS NULL
    CREATE USER usr_analista_prueba WITHOUT LOGIN;

IF DATABASE_PRINCIPAL_ID('usr_operativo_prueba') IS NULL
    CREATE USER usr_operativo_prueba WITHOUT LOGIN;
GO

-- Asignar usuarios a sus roles
IF IS_ROLEMEMBER('rol_administrador',
                 'usr_admin_prueba') = 0
    ALTER ROLE rol_administrador
    ADD MEMBER usr_admin_prueba;

IF IS_ROLEMEMBER('rol_analista',
                 'usr_analista_prueba') = 0
    ALTER ROLE rol_analista
    ADD MEMBER usr_analista_prueba;

IF IS_ROLEMEMBER('rol_operativo',
                 'usr_operativo_prueba') = 0
    ALTER ROLE rol_operativo
    ADD MEMBER usr_operativo_prueba;
GO

-- Verificar usuarios y roles
SELECT
    r.name AS Rol,
    u.name AS Usuario
FROM sys.database_role_members AS rm
INNER JOIN sys.database_principals AS r
    ON rm.role_principal_id = r.principal_id
INNER JOIN sys.database_principals AS u
    ON rm.member_principal_id = u.principal_id
WHERE r.name IN (
    'rol_administrador',
    'rol_analista',
    'rol_operativo'
)
ORDER BY r.name;
