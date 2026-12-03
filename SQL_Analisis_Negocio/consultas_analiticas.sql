sql
-- ============================================================================
-- PROYECTO: ANÁLISIS DE RETENCIÓN, INGRESOS Y TOP PRODUCTOS EN STREAMING (SQL)
-- Técnicas: JOIN, LEFT JOIN, CASE WHEN, CTE y Window Functions (PARTITION BY)
-- ============================================================================

-- 1. MÉTRICAS DE PAGOS POR PAÍS (Pivoteo condicional con CASE WHEN)
-- Objetivo: Comparar pagos exitosos vs. fallidos por país durante el año 2026.
SELECT 
    u.pais, 
    SUM(CASE WHEN p.estatus = 'Exitoso' THEN 1 ELSE 0 END) AS pagos_exitosos, 
    SUM(CASE WHEN p.estatus = 'Fallido' THEN 1 ELSE 0 END) AS pagos_fallidos,
    ROUND(
        SUM(CASE WHEN p.estatus = 'Exitoso' THEN 1.0 ELSE 0 END) / COUNT(p.id_pago) * 100, 
        2
    ) AS tasa_exito_pct
FROM usuarios AS u
JOIN pagos AS p
    ON u.id_usuario = p.id_usuario
WHERE p.fecha_pago >= '2026-01-01' 
  AND p.fecha_pago <= '2026-12-31'
GROUP BY u.pais
ORDER BY pagos_exitosos DESC;


-- 2. DETECCIÓN DE RIESGO DE CHURN / INACTIVIDAD (LEFT JOIN + IS NULL)
-- Objetivo: Identificar usuarios con plan Premium sin actividad de reproducción.
SELECT 
    u.id_usuario, 
    u.nombre,
    u.pais,
    u.fecha_registro
FROM usuarios AS u
LEFT JOIN reproducciones AS r
    ON u.id_usuario = r.id_usuario
WHERE u.plan = 'Premium' 
  AND r.id_reproduccion IS NULL;


-- 3. TOP CONTENIDO MÁS CONSUMIDO POR PAÍS (CTE + ROW_NUMBER con PARTITION BY)
-- Objetivo: Obtener el título con mayor cantidad de minutos vistos en cada país.
WITH ranking_por_pais AS (
    SELECT 
        u.pais,
        r.titulo,
        SUM(r.minutos_vistos) AS total_minutos,
        ROW_NUMBER() OVER(
            PARTITION BY u.pais 
            ORDER BY SUM(r.minutos_vistos) DESC
        ) AS ranking
    FROM usuarios AS u
    JOIN reproducciones AS r
        ON u.id_usuario = r.id_usuario
    GROUP BY u.pais, r.titulo
)
SELECT 
    pais, 
    titulo AS titulo_mas_visto, 
    total_minutos
FROM ranking_por_pais
WHERE ranking = 1
ORDER BY total_minutos DESC;


-- 4. BENCHMARKING SALARIAL Y EFICIENCIA LOGÍSTICA (Window Function AVG + CASE)
-- Objetivo: Calcular porcentaje de entregas a tiempo por transportista.
SELECT 
    transportista,
    COUNT(id_envio) AS total_envios,
    ROUND(
        AVG(CASE WHEN fecha_entrega_real <= fecha_prometida THEN 100.0 ELSE 0 END), 
        2
    ) AS porcentaje_a_tiempo
FROM envios
GROUP BY transportista
ORDER BY porcentaje_a_tiempo DESC;
