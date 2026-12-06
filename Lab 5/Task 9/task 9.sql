/*
9: Predict the output. Write your prediction first, then run each query and record the actual result. On MySQL or SQL Server, translate each query using Section 7.7 (for example, omit FROM dual on SQL Server).
*/

-- Query 1 (CASE + COALESCE)
-- Prediction: result = 'two', value = 'C'
SELECT
    CASE 2
        WHEN 1 THEN 'one'
        WHEN 2 THEN 'two'
        ELSE 'other'
    END AS result,
    COALESCE(NULL, NULL, 'C', 'D') AS value;


-- Query 2 (FORMAT + CAST arithmetic)
-- Prediction: '1,250.50' and 50
SELECT
    FORMAT(1250.5, 2),
    CAST('45' AS DECIMAL) + 5;


-- Query 3 (IFNULL + NULLIF)
-- Prediction: 'N/A', NULL, 10
SELECT
    IFNULL(NULL, 'N/A'),
    NULLIF(10, 10),
    NULLIF(10, 20);
