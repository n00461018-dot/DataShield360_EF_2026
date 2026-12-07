
import csv
import random
import hashlib
from pathlib import Path
from datetime import date, timedelta

random.seed(42)

ruta = Path(__file__).resolve().parent.parent / "DATASETS"
ruta.mkdir(parents=True, exist_ok=True)

productos = [
    (1, "Laptop Lenovo", "Tecnologia", 2800),
    (2, "Monitor Samsung", "Tecnologia", 650),
    (3, "Teclado Logitech", "Accesorios", 85),
    (4, "Mouse inalambrico", "Accesorios", 55),
    (5, "Impresora Epson", "Tecnologia", 950),
    (6, "Disco SSD 1TB", "Almacenamiento", 320),
    (7, "Memoria USB 64GB", "Almacenamiento", 45),
    (8, "Router TP-Link", "Redes", 180)
]

sucursales = ["Lima", "Arequipa", "Trujillo"]

columnas = [
    "id_venta", "fecha", "id_cliente",
    "id_producto", "producto", "categoria",
    "sucursal", "cantidad", "precio_unitario",
    "importe_neto"
]

for volumen in [10000, 50000, 100000]:

    random.seed(42)
    archivo = ruta / f"ventas_{volumen}.csv"

    with open(archivo, "w", newline="", encoding="utf-8") as f:
        escritor = csv.writer(f)
        escritor.writerow(columnas)

        for i in range(1, volumen + 1):

            producto = random.choice(productos)
            cantidad = random.randint(1, 10)
            fecha = date(2026, 1, 1) + timedelta(
                days=random.randint(0, 364)
            )

            escritor.writerow([
                i,
                fecha.isoformat(),
                random.randint(1, 1000),
                producto[0],
                producto[1],
                producto[2],
                random.choice(sucursales),
                cantidad,
                producto[3],
                cantidad * producto[3]
            ])

    hash_archivo = hashlib.sha256(
        archivo.read_bytes()
    ).hexdigest()

    print(f"Dataset generado: {archivo.name}")
    print(f"Registros: {volumen}")
    print(f"SHA256: {hash_archivo}")
    print("-" * 60)

print("GENERACION COMPLETADA CORRECTAMENTE")
