/*
Question: Use DESCRIBE / DESC (or INFORMATION_SCHEMA / sp_help) to display the structure of any second table from Experiment No. 1 (e.g., Departments), and compare it with the structure of Employees.
*/

CREATE TABLE Employees
(
    EMPLID INT PRIMARY KEY,
    EMPNAME VARCHAR(50),
    Department VARCHAR(10),
    Salary DECIMAL(10, 2),
    Bonus DECIMAL(10, 2) NULL
);

INSERT INTO Employees VALUES(1, 'RimshA Ramzan', 'IET', 50000, 1000);
INSERT INTO Employees VALUES(2, 'Ali Haroon', 'IET', 50000, 1000);
INSERT INTO Employees VALUES(3, 'Samra Fatima', 'IET', 50000, 1000);

SELECT *
FROM Employees;

CREATE TABLE Department
(
    DepID INT PRIMARY KEY,
    DepName VARCHAR(50),
    Location VARCHAR(50)
);

INSERT INTO Department VALUES(1, 'FET', 'Lahore');
INSERT INTO Department VALUES(2, 'FET', 'Lahore');

SELECT *
FROM Department;

DESCRIBE Department;
DESCRIBE Employees;
