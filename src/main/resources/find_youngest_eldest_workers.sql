SELECT 'YOUNGEST' AS type, name, birthday
FROM worker
WHERE birthday = (SELECT MAX(birthday) from worker)
UNION
SELECT 'ELDEST' AS type, name, birthday
FROM worker
WHERE birthday =(SELECT MIN(birthday) from worker);