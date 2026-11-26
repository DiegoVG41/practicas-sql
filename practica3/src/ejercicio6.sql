SELECT title, production_countries, production_companies
FROM movies
WHERE LOWER(production_countries) LIKE '%spain%'
   OR LOWER(production_countries) LIKE '%esp%'
   OR LOWER(production_companies) LIKE '%spain%'
   OR LOWER(production_companies) LIKE '%esp%';