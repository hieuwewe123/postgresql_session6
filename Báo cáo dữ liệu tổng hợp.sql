
--1
select name, city from bai1.oldcustomers
union
select name, city from bai1.newcustomers

--2
select name, city from bai1.oldcustomers
intersect
select name, city from bai1.newcustomers

--3
select count(*), city from bai1.oldcustomers
group by city
union
select count(*), city from bai1.newcustomers
group by city

--4
SELECT city
FROM (
    SELECT city, COUNT(*) as customer_count
    FROM (
        SELECT city FROM bai1.OldCustomers
        UNION ALL
        SELECT city FROM bai1.NewCustomers
    ) AS all_customers
    GROUP BY city
) AS city_counts
WHERE customer_count = (
    SELECT MAX(customer_count)
    FROM (
        SELECT city, COUNT(*) as customer_count
        FROM (
            SELECT city FROM bai1.OldCustomers
            UNION ALL
            SELECT city FROM bai1.NewCustomers
        ) AS all_customers
        GROUP BY city
    ) AS max_counts
); 