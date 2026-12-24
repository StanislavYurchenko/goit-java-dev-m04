SELECT c.name, COUNT(p.id) AS project_count
FROM client c
         JOIN project p ON c.id = p.client_id
GROUP BY c.id, c.name
HAVING COUNT(p.id) = (
    SELECT MAX(cnt)
    FROM (
             SELECT COUNT(id) AS cnt
             FROM project
             GROUP BY client_id
         ) AS project_counts
);