/*
Question: (Levels of abstraction): Complete the following steps on your platform and attach one screenshot for each of Steps 1 to 3 (Figures 6 to 8).
Step 1 - External level. Create a view that exposes only what the compensation review needs, then query it with ORDER BY:
Step 2 - Internal level. Create an index and display it:
Step 3 - Physical level. Observe (you cannot directly control) how much storage the table uses:
*/

-- Preparation script
IF DB_ID('CompanyDB') IS NULL CREATE DATABASE CompanyDB;
GO
USE CompanyDB;
GO
DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees (
    EmpID      INT PRIMARY KEY,
    EmpName    VARCHAR(50),
    Department VARCHAR(30),
    Salary     DECIMAL(10,2)
);

INSERT INTO Employees VALUES (101, 'Ali',    'IT',      120000);
INSERT INTO Employees VALUES (102, 'Sara',   'HR',       95000);
INSERT INTO Employees VALUES (103, 'Ahmed',  'IT',       85000);
INSERT INTO Employees VALUES (104, 'Ayesha', 'Finance', 135000);
INSERT INTO Employees VALUES (105, 'Hamza',  'IT',      150000);
INSERT INTO Employees VALUES (106, 'Hina',   'HR',      110000);
INSERT INTO Employees VALUES (107, 'Usman',  'Finance',  90000);
INSERT INTO Employees VALUES (108, 'Zainab', 'IT',      100000);

-- Step 1 - External level
GO
CREATE VIEW HR_Compensation_View AS
SELECT EmpName, Department, Salary
FROM Employees
WHERE Department = 'IT'
AND Salary > 100000;
GO
SELECT *
FROM HR_Compensation_View
ORDER BY Salary DESC;

-- Step 2 - Internal level
CREATE INDEX idx_emp_dept
ON Employees (Department);
GO
EXEC sp_helpindex 'Employees';

-- Step 3 - Physical level
USE CompanyDB;
GO
EXEC sp_spaceused 'Employees';
