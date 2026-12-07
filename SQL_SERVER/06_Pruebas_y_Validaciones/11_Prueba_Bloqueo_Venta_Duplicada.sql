
USE DataShield360;
GO

-- PRUEBA DE EJECUCION COMO USUARIO OPERATIVO

EXECUTE AS USER = 'usr_operativo_prueba';

BEGIN TRY

    EXEC dbo.sp_ProcesarVenta
        @id_venta = 1;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS Codigo_Error,
        ERROR_MESSAGE() AS Mensaje_Error;

END CATCH;

REVERT;
GO
