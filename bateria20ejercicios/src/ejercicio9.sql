SELECT 
    countrycode,
    COUNT(*) AS num_ciudades,
    SUM(population) AS poblacion_total
FROM city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY num_ciudades DESC;