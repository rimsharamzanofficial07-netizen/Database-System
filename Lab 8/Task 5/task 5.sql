/*
Stage 5 — Data presentation, conversion and missing-value decisions
Prepare a print-ready employee report in which salary values are displayed as whole numbers and hire dates are presented in a clear day/month/year format
and a month-name format. Display salary values with thousands separators. Create a readable employee reference by combining a text label with the employee identifier.
Investigate the effect of converting valid and invalid text values into numbers, and document the results. Prepare alternative presentations of missing commission 
and email values, calculate compensation with missing commission treated as zero, and distinguish a genuinely missing commission from a recorded zero. 
Classify employees into Senior, Mid and Junior salary categories using the company’s salary thresholds of 150,000 and 80,000. 
Display department names for the company’s department identifiers and provide a clear label for employees who have no department.
Compare the available approaches and justify the one selected for the final report.
*/


USE TechMart;
GO

SELECT
    EmpID,
    FirstName,
    LastName,
    JobTitle,
    FORMAT(Salary, 'N0', 'en-US') AS FormattedSalary,
    FORMAT(HireDate, 'dd/MM/yyyy') AS HireDate_DayMonthYear,
    FORMAT(HireDate, 'MMMM dd, yyyy') AS HireDate_MonthName,
    'Employee ID: ' + CAST(EmpID AS VARCHAR(10)) AS EmployeeReference
FROM Employee;
GO

SELECT
    ValueText,
    TRY_CONVERT(INT, ValueText) AS ConvertedNumber,
    CASE
        WHEN TRY_CONVERT(INT, ValueText) IS NULL
        THEN 'Invalid value'
        ELSE 'Valid value'
    END AS ConversionResult
FROM (VALUES
    ('1500'),
    ('80000'),
    ('ABC'),
    ('12X5')
) AS ConversionData(ValueText);
GO

SELECT
    EmpID,
    FirstName,
    LastName,
    Commission,
    CASE
        WHEN Commission IS NULL THEN 'Not Recorded'
        WHEN Commission = 0 THEN 'Recorded Zero'
        ELSE CAST(Commission AS VARCHAR(30))
    END AS Commission_Alternative1,
    COALESCE(CAST(Commission AS VARCHAR(30)), 'Missing') AS Commission_Alternative2,
    Salary + ISNULL(Commission, 0) AS TotalCompensation
FROM Employee;
GO

SELECT
    EmpID,
    FirstName,
    LastName,
    Email,
    CASE
        WHEN Email IS NULL OR LTRIM(RTRIM(Email)) = ''
        THEN 'Email Not Available'
        ELSE Email
    END AS Email_Alternative1,
    COALESCE(NULLIF(Email, ''), 'Not Provided') AS Email_Alternative2
FROM Employee;
GO

SELECT
    EmpID,
    FirstName,
    LastName,
    Salary,
    CASE
        WHEN Salary >= 150000 THEN 'Senior'
        WHEN Salary >= 80000 THEN 'Mid'
        ELSE 'Junior'
    END AS SalaryCategory
FROM Employee;
GO

SELECT
    E.EmpID,
    E.FirstName,
    E.LastName,
    E.DeptID,
    COALESCE(D.DeptName, 'No Department Assigned') AS DepartmentName
FROM Employee E
LEFT JOIN Department D
    ON E.DeptID = D.DeptID;
GO

SELECT
    E.EmpID,
    'Employee ID: ' + CAST(E.EmpID AS VARCHAR(10)) AS EmployeeReference,
    E.FirstName + ' ' + E.LastName AS EmployeeName,
    E.JobTitle,
    FORMAT(E.Salary, 'N0', 'en-US') AS Salary,
    FORMAT(E.HireDate, 'dd/MM/yyyy') AS HireDate,
    FORMAT(E.HireDate, 'MMMM dd, yyyy') AS HireDateMonthName,
    CASE
        WHEN E.Commission IS NULL THEN 'Not Recorded'
        WHEN E.Commission = 0 THEN 'Recorded Zero'
        ELSE FORMAT(E.Commission, 'N0', 'en-US')
    END AS Commission,
    E.Salary + ISNULL(E.Commission, 0) AS TotalCompensation,
    CASE
        WHEN E.Salary >= 150000 THEN 'Senior'
        WHEN E.Salary >= 80000 THEN 'Mid'
        ELSE 'Junior'
    END AS SalaryCategory,
    COALESCE(D.DeptName, 'No Department Assigned') AS DepartmentName,
    COALESCE(NULLIF(E.Email, ''), 'Not Provided') AS Email
FROM Employee E
LEFT JOIN Department D
    ON E.DeptID = D.DeptID
ORDER BY E.EmpID;
GO
