--1
INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
    ('Nguyen Van An', 'IT', 8000000.00, '2023-03-15'),
    ('Tran Thi Bich', 'HR', 6500000.00, '2022-11-10'),
    ('Le Van Cuong', 'IT', 7500000.00, '2023-07-20'),
    ('Pham Thi Dung', 'Finance', 9000000.00, '2024-01-05'),
    ('Hoang Van Anh', 'IT', 7000000.00, '2023-09-10'),
    ('Do Thi Mai', 'HR', 5500000.00, '2022-06-01');
--2
UPDATE Employee
SET salary = salary * 1.10
WHERE department = 'IT';
--3
DELETE FROM Employee
WHERE salary < 6000000;
--4
SELECT full_name, department, salary, hire_date
FROM Employee
WHERE LOWER(full_name) LIKE '%an%';
--5
SELECT full_name, department, salary, hire_date
FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';