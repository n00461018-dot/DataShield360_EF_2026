
USE DataShield360;
GO

SELECT TOP 1
    id_cliente,
    razon_social,
    ruc,
    telefono,
    correo
FROM dbo.Clientes
ORDER BY id_cliente;
GO
