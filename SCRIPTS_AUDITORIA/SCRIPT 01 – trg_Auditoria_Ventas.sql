
USE [DataShield360];
GO

CREATE OR ALTER TRIGGER dbo.trg_Auditoria_Ventas
ON dbo.Ventas
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Auditoria
    (
        nombre_tabla,
        tipo_operacion,
        id_registro,
        usuario_bd,
        fecha_operacion,
        datos_anteriores,
        datos_nuevos
    )
    SELECT
        'Ventas',
        'UPDATE',
        i.id_venta,
        SYSTEM_USER,
        SYSDATETIME(),
        d.estado,
        i.estado
    FROM inserted AS i
    INNER JOIN deleted AS d
        ON i.id_venta = d.id_venta
    WHERE i.estado <> d.estado;
END;
GO
