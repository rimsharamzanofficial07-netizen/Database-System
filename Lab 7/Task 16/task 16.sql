/*
Write a query that puts the condition ward_id = 3 in HAVING and another that puts it in WHERE, both returning the total for ward 3.
Attach a screenshot of both. Then write a query that wrongly uses SUM(amount) in WHERE, record the error message and fix it. 
Write one sentence on why WHERE is preferred for plain column conditions.
*/

SELECT
    ward_id,
    SUM(amount) AS total
FROM bill
GROUP BY ward_id
HAVING ward_id = 3;

SELECT
    ward_id,
    SUM(amount) AS total
FROM bill
WHERE ward_id = 3
GROUP BY ward_id;

/*
Wrong query:
SELECT ward_id, SUM(amount) AS total
FROM bill
WHERE SUM(amount) > 50000
GROUP BY ward_id;

Error message:
ERROR 1111 (HY000): Invalid use of group function
*/

SELECT
    ward_id,
    SUM(amount) AS total
FROM bill
GROUP BY ward_id
HAVING SUM(amount) > 50000;
