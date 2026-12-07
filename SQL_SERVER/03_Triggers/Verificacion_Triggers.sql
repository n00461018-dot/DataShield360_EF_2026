
USE DataShield360;
GO

-- VERIFICAR TRIGGERS DE AUDITORIA

SELECT
    T.name AS Nombre_Trigger,
    OBJECT_NAME(T.parent_id) AS Tabla_Asociada,
    T.is_disabled AS Esta_Deshabilitado,
    T.create_date AS Fecha_Creacion
FROM sys.triggers T
WHERE T.parent_class = 1
ORDER BY Tabla_Asociada, Nombre_Trigger;
GO
