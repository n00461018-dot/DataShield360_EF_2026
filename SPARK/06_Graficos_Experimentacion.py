
import csv
from pathlib import Path
import matplotlib.pyplot as plt

raiz = Path(__file__).resolve().parent.parent
ruta = raiz / "EXPERIMENTACION"

archivo = ruta / "Resumen_Estadistico_RE6.csv"

with open(archivo, encoding="utf-8") as f:
    datos = list(csv.DictReader(f))

volumenes = [
    fila["registros"] for fila in datos
]

tiempos = [
    float(fila["media_segundos"])
    for fila in datos
]

desviaciones = [
    float(fila["desviacion_estandar"])
    for fila in datos
]

rendimiento = [
    float(fila["rendimiento_promedio"])
    for fila in datos
]

# GRAFICO 1: TIEMPO DE PROCESAMIENTO

plt.figure(figsize=(10, 6))

barras = plt.bar(
    volumenes,
    tiempos,
    yerr=desviaciones,
    capsize=5,
    color="#2563EB"
)

plt.bar_label(barras, fmt="%.4f", padding=5)

plt.title("DataShield360 - Tiempo de procesamiento")
plt.xlabel("Cantidad de registros")
plt.ylabel("Tiempo promedio (segundos)")
plt.grid(axis="y", alpha=0.25)
plt.tight_layout()

plt.savefig(
    ruta / "01_Comparacion_Tiempos.png",
    dpi=300
)

plt.close()

# GRAFICO 2: RENDIMIENTO

plt.figure(figsize=(10, 6))

barras = plt.bar(
    volumenes,
    rendimiento,
    color="#16A34A"
)

plt.bar_label(barras, fmt="%.2f", padding=5)

plt.title("DataShield360 - Rendimiento de PySpark")
plt.xlabel("Cantidad de registros")
plt.ylabel("Registros por segundo")
plt.grid(axis="y", alpha=0.25)
plt.tight_layout()

plt.savefig(
    ruta / "02_Comparacion_Rendimiento.png",
    dpi=300
)

plt.close()

print("GRAFICOS GENERADOS CORRECTAMENTE")
print("Archivos guardados en:", ruta)
