WITH ciudades AS (
    SELECT 
        countrycode,
        COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT 
        countrycode,
        COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT 
    co.name,
    ci.num_ciudades,
    id.num_idiomas
FROM country co
INNER JOIN ciudades ci
    ON co.code = ci.countrycode
INNER JOIN idiomas id
    ON co.code = id.countrycode
WHERE co.continent = 'South America'
ORDER BY ci.num_ciudades DESC;