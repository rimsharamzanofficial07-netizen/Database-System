
-- 6: Group the bills by doctor and ward and show the number of bills and total for each pair (Section 6.6). Attach a screenshot of the query and its output.


SELECT
    staff_id,
    ward_id,
    COUNT(*) AS bills,
    SUM(amount) AS total
FROM bill
GROUP BY staff_id, ward_id
ORDER BY staff_id, ward_id;
