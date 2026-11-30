# 📊 Análisis Comercial, Rentabilidad y Control de Riesgos en Retail

![Demostración interactiva del Dashboard](Tab_Dina1.gif)

## 🎯 Objetivo del Proyecto
Analizar el desempeño comercial, la rentabilidad por región y la eficiencia operativa de una tienda minorista (retail) en Estados Unidos. El proyecto busca responder preguntas clave de negocio sobre el impacto de los descuentos en los márgenes, la tasa de devoluciones y el rendimiento de los ejecutivos de ventas por territorio.

## 🛠️ Herramientas y Técnicas Utilizadas
* **Limpieza y Transformación de Datos:** Estandarización de registros transaccionales, cálculo de tiempos de envío (`Diasenvio`) y generación de identificadores únicos por vendedor y región (`Vendedor_Codigo`).
* **Modelado y Lógica de Negocio:** 
  * **Clasificación de Rentabilidad (`EstatusProfit`):** Categorización automática de operaciones en *Alta ganancia* y *Ganancia Moderada* según el umbral de beneficio.
  * **Auditoría de Descuentos (`Alerta_Descuento`):** Reglas condicionales (`Revisa` / `ok`) para detectar pedidos con descuentos agresivos que comprometen el margen.
  * **Métricas Condicionales:** Uso de funciones avanzadas (`SUMAR.SI.CONJUNTO`, `CONTAR.SI.CONJUNTO`, `PROMEDIO.SI.CONJUNTO`) y búsquedas dinámicas (`BUSCARX` / `INDICE-COINCIDIR`) para consulta rápida de clientes y pedidos.
* **Análisis Multidimensional:** Tablas dinámicas para desglosar ingresos, ganancias y volumen de productos por categoría y ejecutivo de cuenta.

## 📈 Principales Hallazgos e Indicadores (KPIs)

### 1. Desempeño por Región y Ejecutivo de Ventas

| Región | Ejecutivo de Ventas | Ventas Totales | Ganancia (Profit) | % Participación |
| :--- | :--- | :---: | :---: | :---: |
| **East** | Chuck Magee | $129,750.31 | $77,850.18 | **32.82%** |
| **West** | Anna Andreadi | $119,487.40 | $71,692.44 | **30.23%** |
| **Central** | Kelly Williams | $78,741.98 | $47,245.19 | **19.92%** |
| **South** | Cassandra Brandow | $67,313.56 | $40,388.13 | **17.03%** |
| **Total** | **General** | **$395,293.24** | **$237,175.94** | **100.00%** |

### 2. Distribución por Categoría y Métricas Operativas
* **Volumen por Categoría:** *Office Supplies* lidera el volumen de transacciones con **1,031 productos**, seguido de *Furniture* (**377**) y *Technology* (**353**), sumando **1,761** registros analizados en el tablero.
* **Ventas en Tecnología:** La categoría *Technology* genera **$836,154.03** en ventas totales acumuladas en la base histórica.
* **Segmento Corporativo:** El ticket promedio de clientes *Corporate* alcanza los **$621.98**.
* **Gestión de Riesgos y Devoluciones:** Se identificaron **5,009 pedidos únicos**, de los cuales **800 presentan devoluciones** y **506 clasifican como pedidos críticos** que requieren seguimiento operativo.

## 🖼️ Vistas Detalladas del Proyecto

### Vista 1
![Vista 1](F1.png)

### Vista 2
![Vista 2](F2.png)

### Vista 3
![Vista 3](F3.png)

### Vista 4
![Vista 4](F4.png)

### Vista 5
![Vista 5](F5.png)

## 💡 Recomendaciones de Negocio
* **Control de Descuentos:** Auditar las operaciones marcadas con alerta `Revisa` para proteger la utilidad neta.
* **Replicar Mejores Prácticas:** Analizar la estrategia comercial de las regiones *East* y *West* (que juntas aportan más del **63%** de las ventas) para impulsar el crecimiento en la región *South*.

## 📂 Cómo explorar este proyecto
1. Descarga el archivo `Análisis Comercial-tienda_supermecado.xlsx` desde este repositorio.
2. Ábrelo en **Microsoft Excel** (versión 2019 o Microsoft 365 recomendada).
3. Navega por las pestañas para explorar el tablero interactivo, las tablas dinámicas y las fórmulas aplicadas.

