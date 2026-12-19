WITH media_continente AS (
    SELECT 
        continent,
        ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    WHERE continent = 'Africa'
    GROUP BY continent
)
SELECT 
    c.name,
    c.continent,
    c.lifeexpectancy,
    m.esperanza_media
FROM country c
INNER JOIN media_continente m
    ON c.continent = m.continent
WHERE c.lifeexpectancy > m.esperanza_media
ORDER BY c.lifeexpectancy DESC;