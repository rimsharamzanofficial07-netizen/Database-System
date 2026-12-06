/*
Stage 3 — Employee search and ordered reporting
Management needs focused employee lists for staffing and payroll review. Produce separate reports for employees in the Sales department, 
employees earning more than 70,000 per month, employees hired from 1 January 2022 onward, employees earning between 60,000 and 90,000 inclusive,
and employees holding the positions of Sales Executive or Support Engineer. Identify employees by first-name, last-name and job-title patterns. 
Produce a list of employees with missing commission information and a separate list of employees without a department assignment.
Prepare a report of employees belonging to either Sales or IT Support whose monthly salary exceeds 70,000. Also identify employees outside the Sales department. 
Present the relevant reports in management-friendly order, including highest salary first and department followed by descending salary.
*/

USE TechMart;

SELECT
    E.EmpID,
    E.FirstName,
    E.LastName,
    D.DeptName,
    E.Salary
FROM Employee E
INNER JOIN Department D
    ON E.DeptID = D.DeptID
WHERE D.DeptName = 'Sales';

SELECT
    EmpID,
    FirstName,
    LastName,
    JobTitle,
    Salary
FROM Employee
WHERE Salary > 70000
ORDER BY Salary DESC;

SELECT
    EmpID,
    FirstName,
    LastName,
    HireDate
FROM Employee
WHERE HireDate >= '2022-01-01'
ORDER BY HireDate;

SELECT
    EmpID,
    FirstName,
    LastName,
    Salary
FROM Employee
WHERE Salary BETWEEN 60000 AND 90000
ORDER BY Salary DESC;

SELECT
    EmpID,
    FirstName,
    LastName,
    JobTitle,
    Salary
FROM Employee
WHERE JobTitle IN ('Sales Executive', 'Support Engineer')
ORDER BY JobTitle;

SELECT
    EmpID,
    FirstName,
    LastName,
    JobTitle
FROM Employee
WHERE FirstName LIKE 'A%';

SELECT
    EmpID,
    FirstName,
    LastName,
    JobTitle
FROM Employee
WHERE LastName LIKE '%n';

SELECT
    EmpID,
    FirstName,
    LastName,
    JobTitle
FROM Employee
WHERE JobTitle LIKE '%Engineer%';

SELECT
    EmpID,
    FirstName,
    LastName,
    Salary,
