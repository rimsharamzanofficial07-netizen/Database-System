/*
Task 7: List the wards whose total exceeds 50000, then the wards with more than 3 bills. Add a WHERE condition that ignores bills below 20000 and compare the result. 
Attach a screenshot of the queries, and write one sentence on the difference between WHERE and HAVING.
*/


SELECT
    ward_id,
    SUM(amount) AS total
FROM bill
GROUP BY ward_id
HAVING SUM(amount) > 50000
ORDER BY ward_id;

SELECT
    ward_id,
    COUNT(*) AS bills
FROM bill
GROUP BY ward_id
HAVING COUNT(*) > 3;

SELECT
    ward_id,
    SUM(amount) AS total
FROM bill
WHERE amount >= 20000
GROUP BY ward_id
HAVING SUM(amount) > 100000;
