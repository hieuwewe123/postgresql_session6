--1
INSERT INTO Customer (name, email, phone, points) VALUES
    ('Nguyen Van A', 'a.nguyen@example.com', '0901234567', 150),
    ('Tran Thi B', 'b.tran@example.com', '0912345678', 200),
    ('Le Van C', NULL, '0923456789', 120),
    ('Pham Thi D', 'd.pham@example.com', '0934567890', 180),
    ('Hoang Van E', 'e.hoang@example.com', '0945678901', 250),
    ('Do Thi F', 'f.do@example.com', '0956789012', 130),
    ('Vu Van G', 'g.vu@example.com', '0967890123', 90);
--2
SELECT DISTINCT name
FROM Customer;
--3
SELECT name, email, phone, points
FROM Customer
WHERE email IS NULL;
--4
SELECT name, email, phone, points
FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;
--5
SELECT name, email, phone, points
FROM Customer
ORDER BY name DESC;