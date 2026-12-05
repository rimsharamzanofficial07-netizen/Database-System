/*
Question: (Requirement to SQL): Write one query for each requirement. Each must use WHERE and ORDER BY.
a) Show HR employees with salaries below 120,000, from the lowest salary to the highest.
b) Show Finance and IT employees who earn at least 90,000, sorted by EmpName alphabetically.
c) Show every employee except those in IT, with the highest-paid first.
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

INSERT INTO Employees VALUES (101, 'Ali Haroon',    'IET',     120000);
INSERT INTO Employees VALUES (102, 'RimshA Ramzan', 'IET',      95000);
INSERT INTO Employees VALUES (103, 'Shaiwangi',     'IT',       85000);
INSERT INTO Employees VALUES (104, 'Ayesha',        'Finance', 135000);
INSERT INTO Employees VALUES (105, 'Ali',           'IT',      150000);
INSERT INTO Employees VALUES (106, 'Rimi',          'IT',      110000);
INSERT INTO Employees VALUES (107, 'Mishi',         'HR',       90000);
INSERT INTO Employees VALUES (108, 'Haroon',        'HR',      100000);

-- a) Show HR employees with salaries below 120,000, from the lowest salary to the highest
SELECT * FROM Employees
WHERE Department = 'HR' AND Salary < 120000
ORDER BY Salary ASC;

-- b) Show Finance and IT employees who earn at least 90,000, sorted by EmpName alphabetically
SELECT * FROM Employees
WHERE (Department = 'Finance' OR Department = 'IT') AND Salary >= 90000
ORDER BY EmpName ASC;

-- c) Show every employee except those in IT, with the highest-paid first
SELECT * FROM Employees
WHERE Department <> 'IT'
ORDER BY Salary DESC;
