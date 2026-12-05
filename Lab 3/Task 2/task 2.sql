/*
Question: 2 (Apply WHERE and comparison operators): Write and execute queries that display:
a) all employees from the IT department;
b) employees earning more than 100,000;
c) employees earning 100,000 or more;
d) employees who are not in the HR department (use <>).
*/


-- a) All employees from the IT department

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

SELECT *
FROM Employees
WHERE Department = 'IT';


-- b) Employees earning more than 100,000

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

SELECT *
FROM Employees
WHERE Salary > 100000;


-- c) Employees earning 100,000 or more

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

SELECT *
FROM Employees
WHERE Salary >= 100000;


-- d) Employees who are not in the HR department (use <>)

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

SELECT *
FROM Employees
WHERE Department <> 'HR';
```[cite: 28, 29, 30, 31, 32, 33, 34, 35]
