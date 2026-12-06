/*
Stage 4 — Customer and employee text and date analysis
The customer service manager requires consistent customer names and a review of employee records. 
Produce customer-name views in uppercase, lowercase and a standardised display format. For employees, provide the length of each surname, 
the username portion of each available email address, a four-character staff code formed from the employee’s first initial and the first three letters of the surname,
shortened job-title labels, and a five-character job-title extract. Remove unwanted leading and trailing spaces from a sample text value. 
Prepare a service report showing the current date, each employee’s service period, a review date six months after hiring, hire month, hire year 
and the final calendar date of the hire month. Identify all employees hired during 2020. Compare two reasonable ways of calculating service duration 
and explain any difference that affects long-service eligibility at seven years.
*/


USE TechMart;
SELECT
    CustID,
    UPPER(CustomerName) AS UppercaseName,
    LOWER(CustomerName) AS LowercaseName,
    UPPER(LEFT(LTRIM(CustomerName), 1)) +
    LOWER(SUBSTRING(LTRIM(CustomerName), 2, LEN(LTRIM(CustomerName)))) AS StandardName
FROM Customer;

SELECT
    EmpID,
    LastName,
    LEN(LastName) AS SurnameLength
FROM Employee;

SELECT
    EmpID,
    Email,
    CASE
        WHEN Email IS NULL OR LTRIM(RTRIM(Email)) = ''
        THEN 'Not Available'
        ELSE LEFT(Email, CHARINDEX('@', Email) - 1)
    END AS EmailUsername
FROM Employee;

SELECT
    EmpID,
    FirstName,
    LastName,
    UPPER(LEFT(FirstName, 1) + LEFT(LastName, 3)) AS StaffCode
FROM Employee;

SELECT
    EmpID,
    JobTitle,
    LEFT(JobTitle, 10) AS ShortJobTitle,
    LEFT(JobTitle, 5) AS JobTitleExtract
FROM Employee;

SELECT
    TRIM('   TechMart Electronics   ') AS CleanText;

SELECT
    EmpID,
    FirstName,
    LastName,
    GETDATE() AS CurrentDate,
    DATEDIFF(YEAR, HireDate, GETDATE())
    - CASE
        WHEN DATEADD(YEAR, DATEDIFF(YEAR, HireDate, GETDATE()), HireDate) > GETDATE()
        THEN 1
        ELSE 0
      END AS CompletedServiceYears,
    DATEDIFF(MONTH, HireDate, GETDATE()) AS ServiceMonths,
    DATEADD(MONTH, 6, HireDate) AS ReviewDate,
    MONTH(HireDate) AS HireMonth,
    YEAR(HireDate) AS HireYear,
    EOMONTH(HireDate) AS LastDateOfHireMonth
FROM Employee
ORDER BY EmpID;

SELECT
    EmpID,
    FirstName,
    LastName,
    HireDate
FROM Employee
WHERE HireDate >= '2020-01-01'
  AND HireDate < '2021-01-01'
ORDER BY HireDate;

SELECT
    EmpID,
    FirstName,
    LastName,
    HireDate,
    DATEDIFF(YEAR, HireDate, GETDATE()) AS ApproximateServiceYears,
    DATEDIFF(YEAR, HireDate, GETDATE())
    - CASE
        WHEN DATEADD(YEAR, DATEDIFF(YEAR, HireDate, GETDATE()), HireDate) > GETDATE()
        THEN 1
        ELSE 0
      END AS CompletedServiceYears,
    CASE
        WHEN DATEDIFF(YEAR, HireDate, GETDATE())
            - CASE
                WHEN DATEADD(YEAR, DATEDIFF(YEAR, HireDate, GETDATE()), HireDate) > GETDATE()
                THEN 1
                ELSE 0
              END >= 7
        THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS SevenYearServiceStatus
FROM Employee
ORDER BY HireDate;
