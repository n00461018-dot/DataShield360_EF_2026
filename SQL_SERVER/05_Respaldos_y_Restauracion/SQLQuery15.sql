
USE DataShield360;
GO

EXECUTE AS USER = 'usr_operativo_prueba';

SELECT
    USER_NAME() AS Usuario,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'SELECT') AS Puede_Consultar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'INSERT') AS Puede_Insertar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'UPDATE') AS Puede_Actualizar,
    HAS_PERMS_BY_NAME('dbo.Productos', 'OBJECT', 'DELETE') AS Puede_Eliminar;

REVERT;
GO
