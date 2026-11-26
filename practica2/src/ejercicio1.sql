SELECT title, revenue, budget
FROM movies WHERE status = 'Released' AND revenue < budget AND revenue > 0 AND budget > 0;