/*
Question: (Apply ORDER BY): Write and execute queries that:
a) list EmpName and Salary sorted by Salary in ascending order;
b) list EmpName and Salary sorted by Salary in descending order;
c) list EmpName, Department and Salary sorted by Department alphabetically and, within each department, by Salary from highest to lowest.
*/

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

-- a) List EmpName and Salary sorted by Salary in ascending order
SELECT EmpName, Salary
FROM Employees
ORDER BY Salary ASC;

-- b) List EmpName and Salary sorted by Salary in descending order
SELECT EmpName, Salary
FROM Employees
ORDER BY Salary DESC;

-- c) List EmpName, Department and Salary sorted by Department alphabetically and, within each department, by Salary from highest to lowest
SELECT EmpName, Department, Salary
FROM Employees
ORDER BY Department ASC, Salary DESC;
