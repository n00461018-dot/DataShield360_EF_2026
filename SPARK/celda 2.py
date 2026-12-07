
# DataShield360 - Procesamiento Big Data

#Empresa: Distribuidora Andina Comercial S.A.C.
#Curso: Base de Datos Avanzadas y Big Data
#Universidad: Universidad Privada del Norte
#Competencia: RE6 - Experimentación

#Objetivo: Procesar y analizar datos comerciales
#sintéticos mediante Apache Spark y evaluar su
#rendimiento en diferentes volúmenes de registros.


from pathlib import Path
import sys
import subprocess

raiz = Path.cwd()

if raiz.name == "SPARK":
    raiz = raiz.parent

scripts = raiz / "SPARK"

def ejecutar(nombre):
    subprocess.run(
        [sys.executable, str(scripts / nombre)],
        cwd=str(raiz),
        check=True
    )

print("Proyecto:", raiz)
print("Python:", sys.version)

ejecutar("01_Generar_Datasets.py")

ejecutar("02_Validar_Datasets.py")

ejecutar("03_Procesamiento_Parquet.py")

ejecutar("04_Analisis_SparkSQL.py")

ejecutar("05_Experimentacion_RE6.py")

ejecutar("06_Graficos_Experimentacion.py")

from IPython.display import Image, display

ruta = raiz / "EXPERIMENTACION"

display(Image(
    filename=str(ruta / "01_Comparacion_Tiempos.png")
))

display(Image(
    filename=str(ruta / "02_Comparacion_Rendimiento.png")
))