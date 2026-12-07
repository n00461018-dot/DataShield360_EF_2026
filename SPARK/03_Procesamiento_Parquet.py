
import os
from pathlib import Path

os.environ["JAVA_HOME"] = (
    r"C:\Program Files\Microsoft\jdk-17.0.21.103-hotspot"
)

os.environ["PATH"] = (
    os.environ["JAVA_HOME"] + r"\bin;"
    + os.environ["PATH"]
)

from pyspark.sql import SparkSession

spark = (
    SparkSession.builder
    .appName("DataShield360_Procesamiento")
    .master("local[2]")
    .config("spark.sql.shuffle.partitions", "4")
    .getOrCreate()
)

spark.sparkContext.setLogLevel("ERROR")

ruta = Path(__file__).resolve().parent.parent / "DATASETS"

esquema = """
    id_venta INT,
    fecha DATE,
    id_cliente INT,
    id_producto INT,
    producto STRING,
    categoria STRING,
    sucursal STRING,
    cantidad INT,
    precio_unitario DECIMAL(12,2),
    importe_neto DECIMAL(14,2)
"""

for volumen in [10000, 50000, 100000]:

    archivo = ruta / f"ventas_{volumen}.csv"

    df = (
        spark.read
        .option("header", True)
        .schema(esquema)
        .csv(archivo.as_uri())
    )

    registros_originales = df.count()

    assert registros_originales == volumen, (
        "Cantidad de registros incorrecta"
    )

    # Limpieza de datos
    limpio = (
        df.dropna()
        .filter("cantidad > 0")
        .filter("precio_unitario > 0")
        .filter("importe_neto = cantidad * precio_unitario")
        .dropDuplicates(["id_venta"])
    )

    registros_finales = limpio.count()

    # Almacenamiento en Parquet
    destino = ruta / f"ventas_{volumen}_parquet"

    limpio.write.mode("overwrite").parquet(
        destino.as_uri()
    )

    print("=" * 60)
    print(f"ESCENARIO: {volumen} REGISTROS")
    print(f"Registros originales: {registros_originales}")
    print(f"Registros procesados: {registros_finales}")
    print(f"Registros descartados: "
          f"{registros_originales - registros_finales}")

    print(f"Calidad de datos: "
          f"{registros_finales / registros_originales * 100:.2f}%")

    print(f"Archivo Parquet: {destino.name}")
    print("PROCESAMIENTO COMPLETADO")

spark.stop()

print("TODOS LOS ESCENARIOS PROCESADOS")
