
USE DataShield360;
GO

-- 1. Probar permisos del analista
EXECUTE AS USER = 'usr_analista_prueba';

SELECT
    USER_NAME() AS Usuario_Actual,
    HAS_PERMS_BY_NAME(
        'dbo.Productos', 'OBJECT', 'SELECT'
    ) AS Puede_Consultar,
    HAS_PERMS_BY_NAME(
        'dbo.Productos', 'OBJECT', 'UPDATE'
    ) AS Puede_Modificar;

REVERT;
GO

-- 2. Probar permisos del operativo
EXECUTE AS USER = 'usr_operativo_prueba';

SELECT
    USER_NAME() AS Usuario_Actual,
    HAS_PERMS_BY_NAME(
        'dbo.Inventario', 'OBJECT', 'UPDATE'
    ) AS Puede_Modificar_Inventario,
    HAS_PERMS_BY_NAME(
        'dbo.sp_ProcesarVenta', 'OBJECT', 'EXECUTE'
    ) AS Puede_Ejecutar_Procedimiento;

REVERT;
GO

-- 3. Verificar contexto restaurado
SELECT USER_NAME() AS Usuario_Actual;
