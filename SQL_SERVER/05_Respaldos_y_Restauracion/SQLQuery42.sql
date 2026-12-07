
USE DataShield360;
GO

CREATE OR ALTER TRIGGER dbo.trg_Auditoria_Almacenes
ON dbo.Almacenes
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
        'Almacenes',
        CASE
            WHEN D.id_almacen IS NULL THEN 'INSERT'
            WHEN I.id_almacen IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        COALESCE(I.id_almacen, D.id_almacen),
        SUSER_SNAME(),
        SYSDATETIME(),

        CASE WHEN D.id_almacen IS NOT NULL
        THEN CONCAT(
            'Nombre: ', D.nombre_almacen,
            ', Sucursal: ', D.id_sucursal,
            ', Estado: ', D.estado,
            ', Capacidad: ', D.capacidad_maxima
        ) END,

        CASE WHEN I.id_almacen IS NOT NULL
        THEN CONCAT(
            'Nombre: ', I.nombre_almacen,
            ', Sucursal: ', I.id_sucursal,
            ', Estado: ', I.estado,
            ', Capacidad: ', I.capacidad_maxima
        ) END

    FROM inserted I
    FULL OUTER JOIN deleted D
        ON I.id_almacen = D.id_almacen;
END;
GO
