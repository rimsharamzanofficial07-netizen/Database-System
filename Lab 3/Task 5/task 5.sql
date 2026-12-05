/*
Question: (Real-world requirement): The HR manager asks: "Show the names and salaries of IT employees earning more than 100,000, arranged from the highest salary to the lowest." Translate this requirement into a single query and run it.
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

-- Query
SELECT EmpName, Salary
FROM Employees
WHERE Department = 'IT'
AND Salary > 100000
ORDER BY Salary DESC;
