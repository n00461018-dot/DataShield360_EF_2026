
USE DataShield360;
GO

CREATE OR ALTER TRIGGER dbo.trg_Auditoria_Clientes
ON dbo.Clientes
AFTER INSERT, UPDATE, DELETE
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
        'Clientes',
        CASE
            WHEN D.id_cliente IS NULL THEN 'INSERT'
            WHEN I.id_cliente IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        COALESCE(I.id_cliente, D.id_cliente),
        SUSER_SNAME(),
        SYSDATETIME(),

        CASE WHEN D.id_cliente IS NOT NULL
        THEN CONCAT(
            'Razon social: ', D.razon_social,
            ', RUC: ', D.ruc,
            ', Telefono: ', D.telefono,
            ', Correo: ', D.correo
        ) END,

        CASE WHEN I.id_cliente IS NOT NULL
        THEN CONCAT(
            'Razon social: ', I.razon_social,
            ', RUC: ', I.ruc,
            ', Telefono: ', I.telefono,
            ', Correo: ', I.correo
        ) END

    FROM inserted I
    FULL OUTER JOIN deleted D
        ON I.id_cliente = D.id_cliente;
END;
GO
