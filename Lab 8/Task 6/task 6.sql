/*
Stage 6 — Relationships across business tables
Management needs a consolidated view of the organisation and its transactions. Prepare an employee report showing each employee’s full name, job title,
department name and department location. Prepare an order report showing order number, customer, sales employee where recorded, order amount and order status. 
Assign each employee to the appropriate salary grade according to the salary ranges maintained by the company. Produce reports that retain all departments, 
including departments without employees, and all employees, including those without a department. Identify customers who have never placed an order.
Display every order even when a sales employee has not been recorded, using an appropriate business description for the missing employee. 
Prepare an employee reporting-line list that shows each employee alongside their manager, including the General Manager who has no manager. 
Compare alternative relationship-query approaches and justify the method used in your final reports.
*/


USE TechMart;
GO

-- 1. Employee report (Full Name, Job Title, Department Name, Department Location)
SELECT
    E.EmpID,
    CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeName,
    E.JobTitle,
    COALESCE(D.DeptName, 'No Department Assigned') AS DepartmentName,
    COALESCE(D.Location, 'Not Available') AS DepartmentLocation
FROM Employee E
LEFT JOIN Department D
    ON E.DeptID = D.DeptID
ORDER BY E.EmpID;
GO

-- 2. Order report (Order Number, Customer, Sales Employee where recorded, Order Amount, Order Status)
SELECT
    O.OrderID,
    C.CustomerName,
    COALESCE(CONCAT(E.FirstName, ' ', E.LastName), 'No Sales Employee Recorded') AS SalesEmployee,
    O.Amount,
    O.Status
FROM Orders O
INNER JOIN Customer C
    ON O.CustID = C.CustID
LEFT JOIN Employee E
    ON O.EmpID = E.EmpID
ORDER BY O.OrderID;
GO

-- 3. Assign each employee to the appropriate salary grade (Non-Equijoin)
SELECT
    E.EmpID,
    CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeName,
    E.Salary,
    S.GradeID,
    CASE
        WHEN S.GradeID IS NULL THEN 'No Grade Assigned'
        ELSE CONCAT('Grade ', S.GradeID)
    END AS SalaryGrade
FROM Employee E
LEFT JOIN SalaryGrade S
    ON E.Salary BETWEEN S.MinSalary AND S.MaxSalary
ORDER BY E.EmpID;
GO

-- 4A. Retain all departments, including departments without employees
SELECT
    D.DeptID,
    D.DeptName,
    D.Location,
    E.EmpID,
    COALESCE(CONCAT(E.FirstName, ' ', E.LastName), 'No Employees Assigned') AS EmployeeName
FROM Department D
LEFT JOIN Employee E
    ON D.DeptID = E.DeptID
ORDER BY D.DeptID, E.EmpID;
GO

-- 4B. Retain all departments AND all employees (FULL OUTER JOIN)
SELECT
    D.DeptID,
    COALESCE(D.DeptName, 'No Department Assigned') AS DeptName,
    COALESCE(D.Location, 'Not Available') AS Location,
    E.EmpID,
    COALESCE(CONCAT(E.FirstName, ' ', E.LastName), 'No Employees Assigned') AS EmployeeName
FROM Department D
FULL OUTER JOIN Employee E
    ON D.DeptID = E.DeptID
ORDER BY D.DeptID, E.EmpID;
GO

-- 5. Customers who have never placed an order (Anti-Join)
SELECT
    C.CustID,
    C.CustomerName,
    C.City
FROM Customer C
LEFT JOIN Orders O
    ON C.CustID = O.CustID
WHERE O.OrderID IS NULL
ORDER BY C.CustID;
GO

-- 6. Employee reporting-line list including General Manager (Self-Join)
SELECT
    E.EmpID,
    CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeName,
    E.JobTitle,
    COALESCE(CONCAT(M.FirstName, ' ', M.LastName), 'No Manager (Top Management)') AS ManagerName
FROM Employee E
LEFT JOIN Employee M
    ON E.ManagerID = M.EmpID
ORDER BY E.EmpID;
GO
