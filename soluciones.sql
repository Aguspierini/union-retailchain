-- ══════════════════════════════════════════
-- RetailChain — UNION y UNION ALL
-- Autor: Agustina
-- Fecha: 26/12/2026
-- ══════════════════════════════════════════

-- ── CONSULTA 1: UNION ────────────────────
-- Reporte de Catálogo Unificado
-- Pregunta de negocio: ¿Qué productos únicos comercializa
-- la empresa en toda su red de sucursales?
-- Operador: UNION (elimina filas completamente duplicadas)

SELECT * FROM inventario_sucursal_norte
UNION 
SELECT * FROM inventario_sucursal_sur;

-- ── CONSULTA 2: UNION ALL ────────────────
-- Auditoría de Stock Total
-- Pregunta de negocio: ¿Cuántos registros físicos de stock
-- existen en total entre ambas sucursales?
-- Operador: UNION ALL (mantiene todos los registros incluyendo duplicados)

SELECT * FROM inventario_sucursal_norte
UNION ALL
SELECT * FROM inventario_sucursal_sur;

-- ── CONSULTA 3: COMPARACIÓN DE RESULTADOS ─
-- Ejecutá estas dos consultas para comparar cuántas filas
-- devuelve cada operador y explicá la diferencia en tu README

-- Cantidad de filas con UNION
SELECT COUNT(*) AS filas_union
FROM (
    SELECT * FROM inventario_sucursal_norte
    UNION
    SELECT * FROM inventario_sucursal_sur
) AS resultado_union;

-- Cantidad de filas con UNION ALL
SELECT COUNT(*) AS filas_union_all
FROM (
    SELECT * FROM inventario_sucursal_norte
    UNION ALL
    SELECT * FROM inventario_sucursal_sur
) AS resultado_union_all;
