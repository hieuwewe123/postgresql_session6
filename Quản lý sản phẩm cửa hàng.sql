--1
INSERT INTO Product (name, category, price, stock) VALUES
    ('Laptop Dell', 'Điện tử', 15000000.00, 10),
    ('Tai nghe Sony', 'Điện tử', 2500000.00, 15),
    ('Áo thun', 'Thời trang', 300000.00, 50),
    ('Điện thoại Samsung', 'Điện tử', 12000000.00, 8),
    ('Sách học tiếng Anh', 'Sách', 200000.00, 30);
--2
SELECT name, category, price, stock
FROM Product;
--3
SELECT name, category, price, stock
FROM Product
ORDER BY price DESC
LIMIT 3;
--4
SELECT name, category, price, stock
FROM Product
WHERE category = 'Điện tử' AND price < 10000000;
--5
SELECT name, category, price, stock
FROM Product
ORDER BY stock ASC;