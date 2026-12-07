
USE DataShield360;
GO

-- 1. Permisos del administrador
GRANT SELECT, INSERT, UPDATE, DELETE
ON SCHEMA::dbo
TO rol_administrador;

GRANT EXECUTE
ON SCHEMA::dbo
TO rol_administrador;
GO

-- 2. Permisos del analista
GRANT SELECT ON dbo.Clientes
TO rol_analista;

GRANT SELECT ON dbo.Productos
TO rol_analista;

GRANT SELECT ON dbo.Sucursales
TO rol_analista;

GRANT SELECT ON dbo.Almacenes
TO rol_analista;

GRANT SELECT ON dbo.Inventario
TO rol_analista;

GRANT SELECT ON dbo.Ventas
TO rol_analista;

GRANT SELECT ON dbo.DetalleVentas
TO rol_analista;

GRANT SELECT ON dbo.Distribucion
TO rol_analista;
GO

-- 3. Permisos del operativo
GRANT EXECUTE
ON dbo.sp_ProcesarVenta
TO rol_operativo;

GRANT EXECUTE
ON dbo.sp_ReponerInventario
TO rol_operativo;

GRANT EXECUTE
ON dbo.sp_GenerarAlertasStock
TO rol_operativo;
GO

-- 4. Verificar permisos asignados
SELECT
    r.name AS Nombre_Rol,
    p.permission_name AS Permiso,
    p.state_desc AS Estado,
    p.class_desc AS Tipo_Objeto,
    CASE
        WHEN p.class = 1
        THEN OBJECT_NAME(p.major_id)
        WHEN p.class = 3
        THEN SCHEMA_NAME(p.major_id)
    END AS Objeto
FROM sys.database_permissions AS p
INNER JOIN sys.database_principals AS r
    ON p.grantee_principal_id = r.principal_id
WHERE r.name IN (
    'rol_administrador',
    'rol_analista',
    'rol_operativo'
)
ORDER BY r.name, p.permission_name;
