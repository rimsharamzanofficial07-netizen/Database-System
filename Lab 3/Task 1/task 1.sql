/*
Question: Run the preparation script of Section 7 and verify the data with SELECT * FROM Employees; Attach a screenshot showing all eight rows.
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

SELECT * FROM Employees;

