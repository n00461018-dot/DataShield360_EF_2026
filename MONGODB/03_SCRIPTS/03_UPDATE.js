
use("datashield360");

// Actualizar el estado del comentario del cliente 1
db.comentarios_clientes.updateOne(
    { id_cliente_sql: 1 },
    {
        $set: {
            estado: "Atendido"
        }
    }
);

// Verificar el comentario actualizado
db.comentarios_clientes.find({
    id_cliente_sql: 1
});
