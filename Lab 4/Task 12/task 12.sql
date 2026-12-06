/*
9: Weak entity behaviour. In the bookstore database, count the rows in order_item, delete order 104 from orders, and count the rows in order_item again.
Attach a screenshot of both counts and the DELETE statement,and explain in one sentence why the item rows disappeared.
*/

SELECT COUNT(*) AS Before_Delete FROM order_item;

DELETE FROM orders WHERE order_id = 104;

SELECT COUNT(*) AS After_Delete FROM order_item;
