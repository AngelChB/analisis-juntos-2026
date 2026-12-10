USE analisis_juntos;
GO

-- 1. REVISIÓN DE CALIDAD DE LOS DATOS

-- 1.1 Total de filas
SELECT COUNT(*) AS filas FROM juntos;

-- 1.2 Valores vacíos por columna
SELECT
    SUM(CASE WHEN BIMESTRE      IS NULL THEN 1 ELSE 0 END) AS bimestre,
    SUM(CASE WHEN UBIGEO        IS NULL THEN 1 ELSE 0 END) AS ubigeo,
    SUM(CASE WHEN DEPARTAMENTO  IS NULL THEN 1 ELSE 0 END) AS departamento,
    SUM(CASE WHEN DISTRITO      IS NULL THEN 1 ELSE 0 END) AS distrito,
    SUM(CASE WHEN AFILIADOS     IS NULL THEN 1 ELSE 0 END) AS afiliados,
    SUM(CASE WHEN ABONADOS      IS NULL THEN 1 ELSE 0 END) AS abonados,
    SUM(CASE WHEN TRANSFERENCIA IS NULL THEN 1 ELSE 0 END) AS transferencia
FROM juntos;

-- 1.3 Duplicados (un distrito repetido en el mismo bimestre)
SELECT BIMESTRE, UBIGEO, COUNT(*) AS veces
FROM juntos
GROUP BY BIMESTRE, UBIGEO
HAVING COUNT(*) > 1;

-- 1.4 Valores mínimos y máximos (buscar negativos o datos extraños)
SELECT
    MIN(AFILIADOS)     AS min_afiliados,
    MAX(AFILIADOS)     AS max_afiliados,
    MIN(ABONADOS)      AS min_abonados,
    MAX(ABONADOS)      AS max_abonados,
    MIN(TRANSFERENCIA) AS min_transf,
    MAX(TRANSFERENCIA) AS max_transf
FROM juntos;

-- 1.5 Consistencia: filas donde hay más abonados que afiliados
SELECT COUNT(*) AS filas_raras
FROM juntos
WHERE ABONADOS > AFILIADOS;

-- 1.6 Las diez diferencias más grandes entre abonados y afiliados
SELECT TOP 10
    BIMESTRE, DEPARTAMENTO, DISTRITO,
    AFILIADOS, ABONADOS,
    ABONADOS - AFILIADOS AS diferencia
FROM juntos
WHERE ABONADOS > AFILIADOS
ORDER BY diferencia DESC;

-- 1.7 Cómo se reparten esas filas por bimestre
SELECT BIMESTRE, COUNT(*) AS filas_raras
FROM juntos
WHERE ABONADOS > AFILIADOS
GROUP BY BIMESTRE
ORDER BY BIMESTRE;



-- 2. ANÁLISIS


-- 2.1 Totales por bimestre
SELECT BIMESTRE,
       SUM(AFILIADOS)     AS total_afiliados,
       SUM(ABONADOS)      AS total_abonados,
       SUM(TRANSFERENCIA) AS total_transferencia
FROM juntos
GROUP BY BIMESTRE
ORDER BY BIMESTRE;

-- 2.2 Los 10 departamentos con más dinero transferido
SELECT TOP 10
       DEPARTAMENTO,
       SUM(TRANSFERENCIA) AS total_transferencia
FROM juntos
GROUP BY DEPARTAMENTO
ORDER BY total_transferencia DESC;

-- 2.3 Los 10 departamentos con menos dinero transferido
SELECT TOP 10
       DEPARTAMENTO,
       SUM(TRANSFERENCIA) AS total_transferencia
FROM juntos
GROUP BY DEPARTAMENTO
ORDER BY total_transferencia ASC;

-- 2.4 Los 10 distritos con más dinero transferido
--     (se agrupa por departamento, provincia y distrito porque hay
--      distritos con el mismo nombre en lugares distintos)
SELECT TOP 10
       DEPARTAMENTO, PROVINCIA, DISTRITO,
       SUM(TRANSFERENCIA) AS total_transferencia
FROM juntos
GROUP BY DEPARTAMENTO, PROVINCIA, DISTRITO
ORDER BY total_transferencia DESC;

-- 2.5 Porcentaje de hogares afiliados que recibió el abono, por departamento
SELECT DEPARTAMENTO,
       SUM(AFILIADOS) AS afiliados,
       SUM(ABONADOS)  AS abonados,
       CAST(SUM(ABONADOS) * 100.0 / SUM(AFILIADOS) AS DECIMAL(5,1)) AS porc_abonados
FROM juntos
GROUP BY DEPARTAMENTO
ORDER BY porc_abonados DESC;