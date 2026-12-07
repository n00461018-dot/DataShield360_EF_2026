
USE DataShield360;
GO

CREATE OR ALTER TRIGGER dbo.trg_Auditoria_Productos
ON dbo.Productos
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Auditoria
        (nombre_tabla, tipo_operacion, id_registro,
         usuario_bd, fecha_operacion,
         datos_anteriores, datos_nuevos)
    SELECT
        'Productos',
        CASE
            WHEN d.id_producto IS NULL THEN 'INSERT'
            WHEN i.id_producto IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        COALESCE(i.id_producto, d.id_producto),
        SYSTEM_USER,
        SYSDATETIME(),
        CASE
            WHEN d.id_producto IS NOT NULL
            THEN CONCAT('Nombre: ', d.nombre_producto,
                        ', Precio: ', d.precio)
            ELSE NULL
        END,
        CASE
            WHEN i.id_producto IS NOT NULL
            THEN CONCAT('Nombre: ', i.nombre_producto,
                        ', Precio: ', i.precio)
            ELSE NULL
        END
    FROM inserted AS i
    FULL OUTER JOIN deleted AS d
        ON i.id_producto = d.id_producto;
END;
GO

-- Comprobar que el trigger existe
SELECT
    name AS Nombre_Trigger,
    OBJECT_NAME(parent_id) AS Tabla,
    CASE
        WHEN is_disabled = 0 THEN 'Habilitado'
        ELSE 'Deshabilitado'
    END AS Estado
FROM sys.triggers
WHERE name = 'trg_Auditoria_Productos';
