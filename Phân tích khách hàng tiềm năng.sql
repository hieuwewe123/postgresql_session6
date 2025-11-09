--1
SELECT c.name, COALESCE(SUM(o.total), 0) AS total_spent
FROM Customer c
LEFT JOIN OrderInfo o ON c.id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;
--2
SELECT c.name, SUM(o.total) AS total_spent
FROM Customer c
JOIN OrderInfo o ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total) = (
    SELECT MAX(total_spent)
    FROM (
        SELECT SUM(o2.total) AS total_spent
        FROM OrderInfo o2
        GROUP BY o2.customer_id
    ) AS max_spent
);
--3
SELECT c.name
FROM Customer c
LEFT JOIN OrderInfo o ON c.id = o.customer_id
WHERE o.id IS NULL;
--4
SELECT c.name, SUM(o.total) AS total_spent
FROM Customer c
LEFT JOIN OrderInfo o ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total) > (
    SELECT AVG(total_spent)
    FROM (
        SELECT COALESCE(SUM(o2.total), 0) AS total_spent
        FROM Customer c2
        LEFT JOIN OrderInfo o2 ON c2.id = o2.customer_id
        GROUP BY c2.id
    ) AS avg_spent
);