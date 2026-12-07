
import os
import csv
import time
import statistics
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
    .appName("DataShield360_Experimentacion_RE6")
    .master("local[2]")
    .config("spark.sql.shuffle.partitions", "4")
    .getOrCreate()
)

spark.sparkContext.setLogLevel("ERROR")

raiz = Path(__file__).resolve().parent.parent
datasets = raiz / "DATASETS"
resultados = raiz / "EXPERIMENTACION"

resultados.mkdir(parents=True, exist_ok=True)

mediciones = []
resumen = []

# Calentamiento inicial, no contabilizado
spark.range(1000).count()

for volumen in [10000, 50000, 100000]:

    tiempos = []
    rendimientos = []

    archivo = datasets / f"ventas_{volumen}_parquet"

    df = spark.read.parquet(archivo.as_uri())

    assert df.count() == volumen, (
        f"Volumen incorrecto: {volumen}"
    )

    print("\n" + "=" * 60)
    print(f"ESCENARIO: {volumen} REGISTROS")
    print("=" * 60)

    for repeticion in range(1, 6):

        spark.catalog.clearCache()

        inicio = time.perf_counter()

        df = spark.read.parquet(archivo.as_uri())

        df.createOrReplaceTempView("ventas")

        resultado = spark.sql("""
            SELECT
                producto,
                SUM(cantidad) AS unidades,
                SUM(importe_neto) AS ventas_totales
            FROM ventas
            GROUP BY producto
            ORDER BY ventas_totales DESC
        """).collect()

        fin = time.perf_counter()

        duracion = fin - inicio
        rendimiento = volumen / duracion

        tiempos.append(duracion)
        rendimientos.append(rendimiento)

        mediciones.append([
            volumen,
            repeticion,
            round(duracion, 6),
            round(rendimiento, 2),
            len(resultado)
        ])

        print(
            f"Prueba {repeticion}: "
            f"{duracion:.4f} segundos | "
            f"{rendimiento:.2f} registros/segundo"
        )

    media = statistics.mean(tiempos)
    mediana = statistics.median(tiempos)
    desviacion = statistics.stdev(tiempos)
    rendimiento_medio = statistics.mean(rendimientos)

    resumen.append([
        volumen,
        5,
        round(media, 6),
        round(mediana, 6),
        round(desviacion, 6),
        round(min(tiempos), 6),
        round(max(tiempos), 6),
        round(rendimiento_medio, 2)
    ])

    print(f"Tiempo promedio: {media:.4f} s")
    print(f"Mediana: {mediana:.4f} s")
    print(f"Desviacion estandar: {desviacion:.4f} s")
    print(f"Rendimiento medio: {rendimiento_medio:.2f}")

# Guardar las 15 mediciones

with open(
    resultados / "Resultados_Experimentacion_RE6.csv",
    "w", newline="", encoding="utf-8"
) as f:

    escritor = csv.writer(f)

    escritor.writerow([
        "registros",
        "repeticion",
        "latencia_segundos",
        "registros_por_segundo",
        "productos_resultantes"
    ])

    escritor.writerows(mediciones)

# Guardar el resumen estadistico

with open(
    resultados / "Resumen_Estadistico_RE6.csv",
    "w", newline="", encoding="utf-8"
) as f:

    escritor = csv.writer(f)

    escritor.writerow([
        "registros",
        "repeticiones",
        "media_segundos",
        "mediana_segundos",
        "desviacion_estandar",
        "tiempo_minimo",
        "tiempo_maximo",
        "rendimiento_promedio"
    ])

    escritor.writerows(resumen)

spark.stop()

print("\nEXPERIMENTACION RE6 COMPLETADA")
print("Total de mediciones:", len(mediciones))
print("Resultados guardados en:", resultados)
