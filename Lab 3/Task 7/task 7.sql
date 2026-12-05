/*
Question: (Operator precedence): Write and run both queries below. State the number of rows each returns and explain, in two or three sentences, why the results differ.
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

-- Query A
SELECT * FROM Employees
WHERE Department = 'HR' OR Department = 'IT' AND Salary > 100000;

-- Query B
SELECT * FROM Employees
WHERE (Department = 'HR' OR Department = 'IT') AND Salary > 100000;
