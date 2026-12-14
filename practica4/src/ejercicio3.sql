WITH idiomas_promedio AS (
    SELECT 
        original_language,
        ROUND(AVG(vote_average), 2) AS promedio_votos
    FROM movies
    GROUP BY original_language
)
SELECT 
    movies.title,
    movies.original_language,
    movies.vote_average,
    idiomas_promedio.promedio_votos
FROM movies
JOIN idiomas_promedio 
    ON movies.original_language = idiomas_promedio.original_language
WHERE movies.vote_average > idiomas_promedio.promedio_votos
ORDER BY movies.vote_average DESC;