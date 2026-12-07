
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
    .appName("DataShield360_Validacion")
    .master("local[2]")
    .getOrCreate()
)

spark.sparkContext.setLogLevel("ERROR")

ruta = Path(__file__).resolve().parent.parent / "DATASETS"

for volumen in [10000, 50000, 100000]:

    archivo = ruta / f"ventas_{volumen}.csv"

    df = spark.read.csv(
        str(archivo),
        header=True,
        inferSchema=True
    )

    registros = df.count()

    print("=" * 50)
    print(f"DATASET: {archivo.name}")
    print(f"Registros esperados: {volumen}")
    print(f"Registros encontrados: {registros}")
    print(f"Columnas: {len(df.columns)}")

    assert registros == volumen, "Cantidad incorrecta"

    print("VALIDACION CORRECTA")

    df.show(3, truncate=False)

spark.stop()

print("TODOS LOS DATASETS VALIDADOS")
