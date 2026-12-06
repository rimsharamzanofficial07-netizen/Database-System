/*
Stage 2 — Database structure and employee information
Prepare an employee information report containing each employee’s identification number, full name, job title, department reference, salary, commission,
email address and hire date. Examine and document the structure of the Employee table, including its columns, data types and whether each field permits missing values.
Prepare additional employee views that present annual compensation, compensation after a proposed 10% increase, employee names and job descriptions, and the distinct job titles
used by the company. Identify how incomplete commission and email information affects the displayed results. Present employee names and contact details in a consistent, readable format.
*/


USE TechMart;

SELECT
    EmpID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    JobTitle,
    DeptID,
    Salary,
    Commission,
    Email,
    HireDate
FROM Employee
ORDER BY EmpID;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Employee'
ORDER BY ORDINAL_POSITION;

SELECT
    EmpID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    Salary AS MonthlySalary,
    Salary * 12 AS AnnualSalary,
    Commission,
    (Salary + ISNULL(Commission, 0)) * 12 AS AnnualCompensation
FROM Employee
ORDER BY EmpID;

SELECT
    EmpID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    Salary AS CurrentSalary,
    Salary * 1.10 AS IncreasedSalary,
    Salary * 1.10 * 12 AS NewAnnualSalary
FROM Employee
ORDER BY EmpID;

SELECT
    EmpID,
    CONCAT(FirstName, ' ', LastName) AS EmployeeName,
    JobTitle AS JobDescription
FROM Employee
ORDER BY FirstName;

SELECT DISTINCT
    JobTitle
FROM Employee
ORDER BY JobTitle;

SELECT
    EmpID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    CASE
        WHEN Commission IS NULL THEN 'Not Available'
        ELSE CAST(Commission AS VARCHAR(30))
    END AS CommissionStatus,
    CASE
        WHEN Email IS NULL OR LTRIM(RTRIM(Email)) = ''
        THEN 'Email Not Available'
        ELSE Email
    END AS EmailStatus
FROM Employee
ORDER BY EmpID;

SELECT
    EmpID,
    CONCAT(
        UPPER(LEFT(LTRIM(FirstName), 1)),
        LOWER(SUBSTRING(LTRIM(FirstName), 2, LEN(LTRIM(FirstName)))),
        ' ',
        UPPER(LEFT(LTRIM(LastName), 1)),
        LOWER(SUBSTRING(LTRIM(LastName), 2, LEN(LTRIM(LastName))))
    ) AS FullName,
    CASE
        WHEN Email IS NULL OR LTRIM(RTRIM(Email)) = ''
        THEN 'Not Provided'
        ELSE LOWER(LTRIM(RTRIM(Email)))
    END AS ContactEmail
FROM Employee
ORDER BY EmpID;
