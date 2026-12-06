/*
7: For every order display the order_id, the order_date, the age of the order in months (SYSDATE and MONTHS_BETWEEN or equivalent) 
and a review date six months after the order date (ADD_MONTHS or equivalent). Attach a screenshot of the query and its output.
*/

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT
);
INSERT INTO orders VALUES
(101, '2026-01-15', 1),
(102, '2026-03-10', 2),
(103, '2026-05-20', 1),
(104, '2026-07-15', 3),
(105, '2026-09-01', 2);
SELECT
    order_id,
    order_date,
    TIMESTAMPDIFF(MONTH, order_date, CURDATE()) AS age_months,
    DATE_ADD(order_date, INTERVAL 6 MONTH) AS review_date
FROM orders;
