
USE DataShield360;
GO

-- Actualizar estado de la venta
UPDATE dbo.Ventas
SET estado = 'Confirmada'
WHERE id_venta = 1
  AND estado = 'Registrada';

-- Comprobar el estado de la venta
SELECT
    id_venta,
    estado,
    total
FROM dbo.Ventas
WHERE id_venta = 1;

-- Verificar la auditoria
SELECT
    id_auditoria,
    nombre_tabla,
    tipo_operacion,
    id_registro,
    usuario_bd,
    fecha_operacion,
    datos_anteriores,
    datos_nuevos
FROM dbo.Auditoria
WHERE nombre_tabla = 'Ventas'
  AND id_registro = 1
ORDER BY id_auditoria DESC;
