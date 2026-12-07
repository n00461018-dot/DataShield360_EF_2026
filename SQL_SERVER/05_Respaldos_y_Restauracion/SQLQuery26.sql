
USE DataShield360;
GO

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMNPROPERTY(
        OBJECT_ID(TABLE_SCHEMA + '.' + TABLE_NAME),
        COLUMN_NAME,
        'IsIdentity'
    ) AS Es_Autoincremental
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN ('Ventas', 'DetalleVentas')
  AND COLUMN_NAME IN ('id_venta', 'id_detalle');
GO
