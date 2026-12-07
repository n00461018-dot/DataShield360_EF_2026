
use("datashield360");

// Consultar todos los comentarios
db.comentarios_clientes.find({});

// Buscar comentarios del cliente 1
db.comentarios_clientes.find({
    id_cliente_sql: 1
});
