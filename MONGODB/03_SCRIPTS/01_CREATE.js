
use("datashield360");

// Insertar un comentario de cliente
db.comentarios_clientes.insertOne({
    id_cliente_sql: 1,
    canal: "Web",
    comentario: "El proceso de compra fue rápido y sencillo.",
    fecha: "2026-11-19",
    estado: "Pendiente",
    etiquetas: ["compra", "atencion", "experiencia"],
    metadata: {
        prioridad: "Media",
        origen: "DataShield360",
        tipo: "Comentario de cliente"
    }
});
