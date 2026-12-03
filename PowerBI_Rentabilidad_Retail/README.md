markdown
# 📊 Dashboard Ejecutivo de Rentabilidad y Operaciones Retail (Power BI)

## 🎯 Objetivo del Proyecto
Desarrollar un reporte interactivo de inteligencia de negocios sobre un dataset de **+9,900 transacciones comerciales** para evaluar la rentabilidad neta, estacionalidad de ventas, tiempos logísticos de envío y tasas de devolución por región y vendedor.

## 🖼️ Vistas del Dashboard

![imagen demostrativa Dashboard 1](F13.gif)


![imagen demostrativa Dashboard 2](F14.gif)



## 🛠️ Herramientas y Arquitectura Técnica
* **Power Query (ETL):** Limpieza de datos, estandarización de tipos de fecha y tratamiento de valores nulos (`Discount`).
* **Modelado de Datos:** Diseño en **Esquema en Estrella** conectando la tabla de hechos con una tabla calendario dinámica (`Dim_Calendario`) mediante relación `1:*` unidireccional.
* **DAX (Data Analysis Expressions):** Creación de columnas calculadas (`Dias_Envio`, `Rango_Descuento`) y medidas analíticas con `CALCULATE`, `DIVIDE`, `DISTINCTCOUNT` e inteligencia de tiempo (`SAMEPERIODLASTYEAR`).

## 💡 Principales Hallazgos (Insights)
* **Impacto de Descuentos:** Los descuentos agresivos superiores al 20% erosionan significativamente el margen operativo frente a las ventas sin descuento o con promociones moderadas (1%-20%).
* **Foco en Devoluciones:** La región **West** lidera el volumen total de ingresos ($725,457.82), pero presenta una tasa de devolución del **14.82%**, casi el doble del promedio nacional (**7.86%**).
* **Estacionalidad:** Los picos máximos de ventas se concentran en **marzo, septiembre y el cierre de año (noviembre-diciembre)**.

## 🖼️ Vistas del Proyecto

### 1. Preparación, Limpieza de Datos
![Vista 1](F1.png)

### 2. Limpieza de Datos nulos
![Vista 2](F5.png)

### 3. Limpieza de Datos nulos - confirmación
![Vista 3](F6.png)

### 4. Creación de nuevas Tablas
![vista 4(F7.png)

### 5. Creación de nuevas columnas
![Vista 5(F9.png)

### 6. Operaciones con variables
![Vista 6](F10.png)
