/*
3: Display staff_id, name, hire date in DD-MON-YYYY format (or your platform equivalent), hire date in YYYY/MM/DD format, and salary formatted with a thousands separator. Attach a screenshot of the query and its output.
*/
SELECT
    staff_id,
    name,
    DATE_FORMAT(hire_date, '%d-%b-%Y') AS Hire_Date_1,
    DATE_FORMAT(hire_date, '%Y/%m/%d') AS Hire_Date_2,
    FORMAT(salary, 2) AS Formatted_Salary
FROM staff;
