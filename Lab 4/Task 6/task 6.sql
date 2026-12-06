/*
6: Write a query that returns each customer name in proper case, a three-letter customer code built with SUBSTR and UPPER, and the length of the name.
Sort the result by name. Attach a screenshot of the query and its output.
*/

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    email VARCHAR(60)
);
INSERT INTO customer VALUES
(1, 'ali KHAN', 'ali.khan@mail.com'),
(2, 'sara AHMED', 'sara.ahmed@mail.com'),
(3, 'hAmZa Raza', 'hamza.raza@mail.com'),
(4, 'ayesha NOOR', 'ayesha.noor@mail.com');
SELECT
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(cust_name, ' ', 1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(cust_name, ' ', 1), 2)),
        ' ',
        UPPER(LEFT(SUBSTRING_INDEX(cust_name, ' ', -1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(cust_name, ' ', -1), 2))
    ) AS name,
    SUBSTR(UPPER(cust_name), 1, 3) AS code,
    LENGTH(cust_name) AS name_len
FROM customer
ORDER BY name;
