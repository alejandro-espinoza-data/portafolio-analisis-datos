# 🗄️ Consultas Analíticas y Resolución de Casos de Negocio (SQL)

## 🎯 Objetivo del Proyecto
Resolver preguntas clave de negocio sobre bases de datos relacionales enfocadas en **retención de clientes (Churn), conversión de pagos, consumo de contenido por región y eficiencia logística**.

## 🛠️ Técnicas de SQL Implementadas
* **Uniones Relacionales (`JOIN`, `LEFT JOIN`):** Cruce de tablas normalizadas y detección de registros huérfanos o usuarios inactivos (`IS NULL`).
* **Lógica Condicional (`CASE WHEN`):** Cálculo de métricas pivoteadas y tasas porcentuales de éxito operativo.
* **CTEs (`WITH`) y Funciones de Ventana (`WINDOW FUNCTIONS`):** Segmentación de rankings dinámicos por categoría geográfica mediante `ROW_NUMBER() OVER(PARTITION BY ... ORDER BY ...)`.

## 📂 Contenido del Repositorio
* [`consultas_analiticas.sql`](./consultas_analiticas.sql): Script documentado con las consultas estructuradas y listas para ejecución.
