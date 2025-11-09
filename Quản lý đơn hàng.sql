--1
INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
    (1, '2024-10-05', 1200000.00, 'Pending'),
    (2, '2024-10-15', 750000.00, 'Processing'),
    (3, '2024-09-20', 300000.00, 'Completed'),
    (4, '2024-11-01', 950000.00, 'Shipped'),
    (5, '2024-10-25', 600000.00, 'Pending');
--2
SELECT id, customer_id, order_date, total, status
FROM OrderInfo
WHERE total > 500000;
--3
SELECT id, customer_id, order_date, total, status
FROM OrderInfo
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';
--4
SELECT id, customer_id, order_date, total, status
FROM OrderInfo
WHERE status != 'Completed';
--5
SELECT id, customer_id, order_date, total, status
FROM OrderInfo
ORDER BY order_date DESC
LIMIT 2;