
USE DataShield360;
GO

-- Crear los roles solo si no existen
IF DATABASE_PRINCIPAL_ID('rol_administrador') IS NULL
    CREATE ROLE rol_administrador;
GO

IF DATABASE_PRINCIPAL_ID('rol_analista') IS NULL
    CREATE ROLE rol_analista;
GO

IF DATABASE_PRINCIPAL_ID('rol_operativo') IS NULL
    CREATE ROLE rol_operativo;
GO

-- Verificar los roles creados
SELECT
    name AS Nombre_Rol,
    type_desc AS Tipo,
    create_date AS Fecha_Creacion
FROM sys.database_principals
WHERE name IN (
    'rol_administrador',
    'rol_analista',
    'rol_operativo'
)
ORDER BY name;
