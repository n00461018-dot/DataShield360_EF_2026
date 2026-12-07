
use("datashield360");

// Consultar el documento temporal
db.comentarios_clientes.find({
    id_cliente_sql: 9999
});

// Eliminar el documento de prueba
db.comentarios_clientes.deleteOne({
    id_cliente_sql: 9999,
    estado: "Temporal"
});

// Verificar que el documento fue eliminado
db.comentarios_clientes.find({
    id_cliente_sql: 9999
});
