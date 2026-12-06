/*
4: Run the COUNT(*), COUNT(discount) and COUNT(DISTINCT ward_id) query, then AVG(discount) beside the average that treats NULL as zero (Section 6.2). 
Attach a screenshot, and write one sentence explaining why the two averages differ.
*/


SELECT
    COUNT(*) AS all_rows,
    COUNT(discount) AS with_discount,
    COUNT(DISTINCT ward_id) AS wards_used
FROM bill;

SELECT
    AVG(discount) AS avg_recorded,
    AVG(IFNULL(discount, 0)) AS avg_all_bills
FROM bill;
