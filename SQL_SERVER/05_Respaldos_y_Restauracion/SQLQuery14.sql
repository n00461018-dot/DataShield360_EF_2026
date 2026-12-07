
USE DataShield360;
GO

-- ==========================================
-- PRUEBA 1: USUARIO ADMINISTRADOR
-- ==========================================

EXECUTE AS USER = 'usr_admin_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo', 'SCHEMA', 'SELECT') AS Puede_Consultar,
    HAS_PERMS_BY_NAME('dbo', 'SCHEMA', 'INSERT') AS Puede_Insertar,
    HAS_PERMS_BY_NAME('dbo', 'SCHEMA', 'UPDATE') AS Puede_Actualizar,
    HAS_PERMS_BY_NAME('dbo', 'SCHEMA', 'DELETE') AS Puede_Eliminar;

REVERT;
GO

-- ==========================================
-- PRUEBA 2: USUARIO ANALISTA
-- ==========================================

EXECUTE AS USER = 'usr_analista_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'SELECT') AS Puede_Consultar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'INSERT') AS Puede_Insertar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'UPDATE') AS Puede_Actualizar;

REVERT;
GO

-- ==========================================
-- PRUEBA 3: USUARIO OPERATIVO
-- ==========================================

EXECUTE AS USER = 'usr_operativo_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME(
        'dbo.sp_ProcesarVenta',
        'OBJECT',
        'EXECUTE'
    ) AS Puede_Ejecutar_Procedimiento;

REVERT;
GO
