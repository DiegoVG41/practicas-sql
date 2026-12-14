WITH clasif_view AS (
    SELECT 
        CASE
            WHEN vote_average < 5 THEN 'mala'
            WHEN vote_average >= 5 AND vote_average < 7 THEN 'regular'
            ELSE 'buena'
        END AS calificacion
    FROM movies
)
SELECT 
    calificacion,
    COUNT(*) AS cantidad_peliculas
FROM clasif_view
GROUP BY calificacion
ORDER BY cantidad_peliculas DESC;