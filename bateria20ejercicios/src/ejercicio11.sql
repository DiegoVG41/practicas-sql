WITH clasificacion AS (
    SELECT 
        CASE
            WHEN runtime < 90 THEN 'Corta'
            WHEN runtime BETWEEN 90 AND 120 THEN 'Normal'
            ELSE 'Larga'
        END AS tipo
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT 
    tipo,
    COUNT(*) AS cantidad
FROM clasificacion
GROUP BY tipo
ORDER BY cantidad DESC;