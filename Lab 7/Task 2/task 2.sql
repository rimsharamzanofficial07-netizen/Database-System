-- 2: Run the three verification queries in Section 5.2. Attach a screenshot of the queries and their output.


SELECT * FROM bill ORDER BY bill_id;

SELECT COUNT(*) FROM bill;

SELECT staff_id, name, salary, supervisor_id
FROM staff;
