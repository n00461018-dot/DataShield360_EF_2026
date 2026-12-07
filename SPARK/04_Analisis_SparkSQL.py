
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
    .appName("DataShield360_Analisis")
    .master("local[2]")
    .config("spark.sql.shuffle.partitions", "4")
    .getOrCreate()
)

spark.sparkContext.setLogLevel("ERROR")

ruta = Path(__file__).resolve().parent.parent / "DATASETS"

df = spark.read.parquet(
    (ruta / "ventas_100000_parquet").as_uri()
)

df.createOrReplaceTempView("ventas")

# CONSULTA 1: INDICADORES GENERALES
print("\n=== INDICADORES GENERALES ===")

spark.sql("""
    SELECT
        COUNT(DISTINCT id_venta) AS total_ventas,
        SUM(cantidad) AS unidades_vendidas,
        SUM(importe_neto) AS ventas_totales,
        ROUND(
            SUM(importe_neto) /
            COUNT(DISTINCT id_venta), 2
        ) AS ticket_promedio
    FROM ventas
""").show(truncate=False)

# CONSULTA 2: RANKING DE PRODUCTOS
print("\n=== RANKING DE PRODUCTOS ===")

spark.sql("""
    SELECT
        producto,
        SUM(cantidad) AS unidades_vendidas,
        SUM(importe_neto) AS total_vendido,
        RANK() OVER (
            ORDER BY SUM(importe_neto) DESC
        ) AS posicion
    FROM ventas
    GROUP BY producto
    ORDER BY posicion
""").show(truncate=False)

# CONSULTA 3: TENDENCIA MENSUAL
print("\n=== TENDENCIA MENSUAL ===")

spark.sql("""
    SELECT
        YEAR(fecha) AS anio,
        MONTH(fecha) AS mes,
        COUNT(*) AS numero_ventas,
        SUM(importe_neto) AS ventas_totales
    FROM ventas
    GROUP BY YEAR(fecha), MONTH(fecha)
    ORDER BY anio, mes
""").show(truncate=False)

# CONSULTA 4: VENTAS POR SUCURSAL
print("\n=== VENTAS POR SUCURSAL ===")

spark.sql("""
    SELECT
        sucursal,
        COUNT(*) AS numero_ventas,
        SUM(cantidad) AS unidades_vendidas,
        SUM(importe_neto) AS total_vendido
    FROM ventas
    GROUP BY sucursal
    ORDER BY total_vendido DESC
""").show(truncate=False)

spark.stop()

print("\nANALISIS BIG DATA COMPLETADO")