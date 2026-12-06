/*
5: Run a query that shows cust_name together with its UPPER, LOWER and INITCAP (or equivalent) versions. 
Attach a screenshot of the query and its output.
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
    cust_name,
    UPPER(cust_name) AS upper_name,
    LOWER(cust_name) AS lower_name,
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(cust_name, ' ', 1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(cust_name, ' ', 1), 2)),
        ' ',
        UPPER(LEFT(SUBSTRING_INDEX(cust_name, ' ', -1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(cust_name, ' ', -1), 2))
    ) AS proper_name
FROM customer;
