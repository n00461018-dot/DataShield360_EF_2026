# Power BI – DataShield360 (avance parcial)

Paquete preparado a partir de los nombres de tablas, columnas y scripts del ZIP entregado. No contiene datos inventados ni un archivo `.pbix`: este último se genera al guardar desde Power BI Desktop, conectado a la instancia real de SQL Server.

## Paso 1. Preparar SQL Server
1. Abre SSMS y ejecuta `SELECT @@SERVERNAME AS NombreServidor;`.
2. Confirma que la base **DataShield360** (no la base de prueba) esté ONLINE.
3. Abre y ejecuta `01_SQL/01_Vistas_PowerBI.sql` en SSMS.
4. Verifica que la última consulta muestre cuatro filas con los conteos. Si hay un error de permisos o columnas, guarda el mensaje para corregirlo.

## Paso 2. Conectar Power BI Desktop
1. Abre Power BI Desktop > **Obtener datos** > **SQL Server**.
2. Escribe el nombre del servidor devuelto en SSMS. Base de datos: `DataShield360`.
3. Elige **Importar** y autentícate con las credenciales autorizadas de SQL Server o de Windows.
4. En el Navegador, selecciona estas vistas: `vw_PBI_Ventas`, `vw_PBI_DetalleVentas`, `vw_PBI_Inventario`, `vw_PBI_Alertas`.
5. Haz clic en **Transformar datos**. Renombra las consultas a `Ventas`, `DetalleVentas`, `Inventario` y `Alertas`. Pulsa **Cerrar y aplicar**.
6. Si prefieres utilizar el editor avanzado, en `02_Power_Query/Consultas_M.txt` están las cuatro consultas M opcionales. No es necesario usar ambas maneras.

## Paso 3. Relacionar tablas
- Crea la relación `Ventas[id_venta]` (1) → `DetalleVentas[id_venta]` (*), filtro simple desde Ventas hacia DetalleVentas.
- No relaciones directamente Inventario y DetalleVentas entre sí: ambas contienen múltiples filas por producto, y aparecería una relación muchos-a-muchos.
- Para el dashboard inicial, Inventario y Alertas se usan de forma independiente.

## Paso 4. Medidas DAX
En **Modelado > Nueva medida**, copia y crea **una medida a la vez** desde `03_DAX/Medidas_DAX.txt`. Formatea `Total Ventas` como moneda S/ si la base trabaja en soles.

## Paso 5. Dashboard de una página
Título: `DATASHIELD360 | Ventas e inventario`

Fila superior: tarjetas con `Total Ventas`, `Numero Ventas`, `Unidades Vendidas`, `Stock Disponible`.

Parte media izquierda: gráfico de columnas — Eje: `Ventas[Sucursal]`; Valor: `Total Ventas`.

Parte media derecha: barras — Eje: `DetalleVentas[Producto]`; Valor: `Unidades Vendidas`.

Parte inferior izquierda: barras — Eje: `Inventario[Producto]`; Valor: `Stock Disponible` (puedes sustituir valor por `Inventario[StockActual]` si está agregado como suma).

Parte inferior derecha: tabla — columnas: `Inventario[Producto]`, `Inventario[Almacen]`, `Inventario[StockActual]`, `Inventario[StockMinimo]`, `Inventario[EstadoStock]`. Filtra EstadoStock = Bajo para ver faltantes.

Añade segmentador `Ventas[EstadoVenta]` y otro con `Ventas[FechaVenta]`. Esos segmentadores afectarán los gráficos de ventas, pero no los de inventario, dado que son datos distintos.

Diseño sugerido: fondo blanco o gris claro, encabezado azul oscuro, azul moderado para barras; sin exceso de iconos ni visualizaciones.

## Paso 6. Evidencias y guardado
- Guarda el archivo como `DataShield360_Dashboard_Avance_Parcial.pbix` dentro de `DataShield360_Avance_Parcial/POWER_BI/`.
- Guarda en `POWER_BI/07_Evidencias/` capturas de: (01) conexión/vistas cargadas, (02) relación de tablas, (03) medidas DAX, (04) dashboard final y (05) vista de inventario bajo.
- No es obligatorio el número exacto de capturas salvo indicación expresa de la rúbrica.

## Verificaciones de calidad
- La suma de ventas debe coincidir con `SELECT SUM(total) FROM dbo.Ventas;` sin filtros.
- El conteo de ventas debe coincidir con `SELECT COUNT(*) FROM dbo.Ventas;`.
- El stock debe coincidir con `SELECT SUM(cantidad) FROM dbo.Inventario;`.
- Una alerta creada tras probar stock bajo puede desaparecer o cambiar al reponer; el dashboard debe reflejar el estado actual de SQL Server al actualizar.
- Si salen datos duplicados en gráficos, comprueba la relación `Ventas` → `DetalleVentas` y evita sumar totales de cabecera en la tabla de detalle.

**Alcance:** solo avance parcial hasta Power BI. PySpark queda fuera.
