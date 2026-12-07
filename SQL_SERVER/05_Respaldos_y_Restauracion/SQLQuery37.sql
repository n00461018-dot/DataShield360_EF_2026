
USE DataShield360;
GO

CREATE OR ALTER TRIGGER dbo.trg_Auditoria_Inventario
ON dbo.Inventario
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
        'Inventario',
        CASE
            WHEN D.id_inventario IS NULL THEN 'INSERT'
            WHEN I.id_inventario IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        COALESCE(I.id_inventario, D.id_inventario),
        SUSER_SNAME(),
        SYSDATETIME(),

        CASE
            WHEN D.id_inventario IS NOT NULL
            THEN CONCAT(
                'Producto: ', D.id_producto,
                ', Almacen: ', D.id_almacen,
                ', Cantidad: ', D.cantidad
            )
        END,

        CASE
            WHEN I.id_inventario IS NOT NULL
            THEN CONCAT(
                'Producto: ', I.id_producto,
                ', Almacen: ', I.id_almacen,
                ', Cantidad: ', I.cantidad
            )
        END

    FROM inserted I
    FULL OUTER JOIN deleted D
        ON I.id_inventario = D.id_inventario;
END;
GO
