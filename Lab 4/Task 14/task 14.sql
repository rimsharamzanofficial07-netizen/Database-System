/* 11: List the orders that were placed more than three months ago, showing the order_id, the order_date, the age in months and the date exactly one year after the order date. 
Attach a screenshot of the query and its output.
*/

SELECT
    OrderID AS order_id,
    OrderDate AS order_date,
    TIMESTAMPDIFF(MONTH, OrderDate, CURDATE()) AS age_months,
    DATE_ADD(OrderDate, INTERVAL 1 YEAR) AS one_year_later
FROM Orders
WHERE TIMESTAMPDIFF(MONTH, OrderDate, CURDATE()) > 3;
