--1
SELECT p.name AS product_name, SUM(od.quantity * p.price) AS total_sales
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.name;
--2
SELECT p.category, AVG(od.quantity * p.price) AS avg_sales_per_category
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category;
--3
SELECT p.category, AVG(od.quantity * p.price) AS avg_sales_per_category
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(od.quantity * p.price) > 20000000;
--4
SELECT p.name
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.name
HAVING SUM(od.quantity * p.price) > (
    SELECT AVG(total_revenue)
    FROM (
        SELECT SUM(od2.quantity * p2.price) AS total_revenue
        FROM Product p2
        JOIN OrderDetail od2 ON p2.id = od2.product_id
        GROUP BY p2.id
    ) AS avg_revenue
);
--5
SELECT p.name AS product_name, COALESCE(SUM(od.quantity), 0) AS total_quantity_sold
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.name;