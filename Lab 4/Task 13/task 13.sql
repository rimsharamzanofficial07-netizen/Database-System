/*
10: Write a query that lists customers whose name is longer than 9 characters, shows the name in proper case and a three-letter code,
and is sorted by LENGTH of the name (this uses functions in WHERE and ORDER BY). Attach a screenshot of the query and its output.
*/

SHOW TABLES;
SELECT
    cust_name,
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(cust_name, ' ', 1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(cust_name, ' ', 1), 2)),
        ' ',
        UPPER(LEFT(SUBSTRING_INDEX(cust_name, ' ', -1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(cust_name, ' ', -1), 2))
    ) AS ProperCase,
    UPPER(LEFT(cust_name, 3)) AS ThreeLetterCode
FROM customer
WHERE LENGTH(cust_name) > 9
ORDER BY LENGTH(cust_name);
