/*
Find the highest average bill per ward using the nested form (Oracle) or the derived-table form from Appendix A.
Record the value, then explain in two sentences why a nested group function cannot be used in MySQL or SQL Server.
*/


SELECT
    MAX(avg_bill) AS highest_avg_bill
FROM (
    SELECT
        ward_id,
        AVG(amount) AS avg_bill
    FROM bill
    GROUP BY ward_id
) AS ward_averages;
