/*
5: Show name, salary, commission, salary + commission and salary + NVL(commission,0) (or equivalent). Attach a screenshot, then write one sentence explaining why three staff members have an empty raw total.
*/


SELECT
    name,
    salary,
    comission,
    salary + comission AS Raw_Total,
    salary + IFNULL(comission, 0) AS Total
FROM staff;
