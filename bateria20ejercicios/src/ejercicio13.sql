SELECT 
    language,
    COUNT(*) AS num_paises
FROM countrylanguage
WHERE isofficial = 'T'
GROUP BY language
HAVING COUNT(*) >= 5
ORDER BY num_paises DESC, language ASC;