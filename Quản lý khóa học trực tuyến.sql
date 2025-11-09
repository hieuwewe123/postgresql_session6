--1
INSERT INTO Course (title, instructor, price, duration) VALUES
    ('Introduction to SQL', 'John Doe', 1500000.00, 40),
    ('Python Basics', 'Jane Smith', 1200000.00, 25),
    ('Advanced SQL Demo', 'Bob Johnson', 2000000.00, 50),
    ('Java Programming', 'Alice Brown', 1800000.00, 35),
    ('Data Analysis', 'Mike Wilson', 900000.00, 20),
    ('SQL for Beginners', 'Emma Davis', 1300000.00, 30);
--2
UPDATE Course
SET price = price * 1.15
WHERE duration > 30;
--3
DELETE FROM Course
WHERE LOWER(title) LIKE '%demo%';
--4
SELECT title, instructor, price, duration
FROM Course
WHERE LOWER(title) LIKE '%sql%';
--5
SELECT title, instructor, price, duration
FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;