
USE DataShield360;
GO

-- PROBAR PERMISOS DEL ADMINISTRADOR
EXECUTE AS USER = 'usr_admin_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'SELECT') AS PuedeConsultar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'INSERT') AS PuedeInsertar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'UPDATE') AS PuedeActualizar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'DELETE') AS PuedeEliminar;

REVERT;
GO

-- PROBAR PERMISOS DEL ANALISTA
EXECUTE AS USER = 'usr_analista_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'SELECT') AS PuedeConsultar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'INSERT') AS PuedeInsertar;

REVERT;
GO

-- PROBAR PERMISOS DEL OPERATIVO
EXECUTE AS USER = 'usr_operativo_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.sp_ProcesarVenta', 'OBJECT', 'EXECUTE') AS PuedeProcesarVenta,
    HAS_PERMS_BY_NAME('dbo.sp_ReponerInventario', 'OBJECT', 'EXECUTE') AS PuedeReponerInventario,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'INSERT') AS PuedeInsertarProductos;

REVERT;
GO
