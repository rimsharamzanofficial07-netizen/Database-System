/*
Stage 7 — Business summaries and management reporting
The finance and sales teams require summary information rather than individual transaction rows. Prepare an overall employee summary containing the total number of employees,
the number with recorded commission, the number assigned to departments, total, average, minimum and maximum salary, and the earliest hire date. Compare the average commission
when missing values are excluded and when they are treated as zero. Calculate employee counts by department, total and average salary by department, average salary by job title,
and employee counts by department and job title. Identify departments with an average salary above 90,000 and job titles held by more than one employee. For delivered orders,
calculate each customer’s total purchase amount and identify customers whose delivered purchases exceed 250,000. For every Sales employee, report the number of orders and total
order value, retaining employees who have no orders. Explain how your query design distinguishes conditions applied to individual records from conditions applied togrouped results.
*/


USE TechMart;
GO

SELECT
    COUNT(*) AS TotalEmployees,
    COUNT(Commission) AS EmployeesWithCommission,
    COUNT(DeptID) AS EmployeesWithDepartment,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary,
    MIN(HireDate) AS EarliestHireDate
FROM Employee;
GO

SELECT
    AVG(Commission) AS Average_ExcludingMissing,
    AVG(ISNULL(Commission, 0)) AS Average_TreatingMissingAsZero
FROM Employee;
GO

SELECT
    D.DeptID,
    D.DeptName,
    COUNT(E.EmpID) AS EmployeeCount,
    SUM(E.Salary) AS TotalSalary,
    AVG(E.Salary) AS AverageSalary
FROM Department D
LEFT JOIN Employee E
    ON D.DeptID = E.DeptID
GROUP BY D.DeptID, D.DeptName;
GO

SELECT
    D.DeptName,
    AVG(E.Salary) AS AverageSalary
FROM Department D
INNER JOIN Employee E
    ON D.DeptID = E.DeptID
GROUP BY D.DeptName
HAVING AVG(E.Salary) > 90000;
GO

SELECT
    JobTitle,
    AVG(Salary) AS AverageSalary
FROM Employee
GROUP BY JobTitle;
GO

SELECT
    JobTitle,
    COUNT(*) AS EmployeeCount
FROM Employee
GROUP BY JobTitle
HAVING COUNT(*) > 1;
GO

SELECT
    D.DeptName,
    E.JobTitle,
    COUNT(E.EmpID) AS EmployeeCount
FROM Department D
LEFT JOIN Employee E
    ON D.DeptID = E.DeptID
GROUP BY D.DeptName, E.JobTitle;
GO

SELECT
    C.CustID,
    C.CustomerName,
    SUM(O.Amount) AS TotalDeliveredPurchases
FROM Customer C
INNER JOIN Orders O
    ON C.CustID = O.CustID
WHERE O.Status = 'Delivered'
GROUP BY C.CustID, C.CustomerName
HAVING SUM(O.Amount) > 250000;
GO

SELECT
    E.EmpID,
    CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeName,
    COUNT(O.OrderID) AS TotalOrders,
    ISNULL(SUM(O.Amount), 0) AS TotalOrderValue
FROM Employee E
LEFT JOIN Orders O
    ON E.EmpID = O.EmpID
WHERE E.JobTitle LIKE '%Sales%'
GROUP BY E.EmpID, E.FirstName, E.LastName
ORDER BY EmployeeName;
GO
