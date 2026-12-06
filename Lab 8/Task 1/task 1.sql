/*
Stage 1 — Database installation and environment verification
Set up the selected database management system and connect to a working database instance.
Establish the TechMart database and its five business tables from the instructor-provided data package.
Verify the database environment, confirm that all required tables are available, and inspect the records stored in each table. 
Document the DBMS name and version, database name, table names, and record counts.
*/


USE master;
GO

IF DB_ID('TechMart') IS NOT NULL
BEGIN
    ALTER DATABASE TechMart SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE TechMart;
END;
GO

CREATE DATABASE TechMart;
GO

USE TechMart;
GO

CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    JobTitle VARCHAR(100),
    DeptID INT NULL,
    Salary DECIMAL(12,2),
    Commission DECIMAL(12,2) NULL,
    Email VARCHAR(100) NULL,
    HireDate DATE,
    ManagerID INT NULL,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID),
    FOREIGN KEY (ManagerID) REFERENCES Employee(EmpID)
);

CREATE TABLE SalaryGrade (
    GradeID INT PRIMARY KEY,
    MinSalary DECIMAL(12,2),
    MaxSalary DECIMAL(12,2)
);

CREATE TABLE Customer (
    CustID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustID INT,
    EmpID INT NULL,
    OrderDate DATE,
    Amount DECIMAL(12,2),
    Status VARCHAR(50),
    FOREIGN KEY (CustID) REFERENCES Customer(CustID),
    FOREIGN KEY (EmpID) REFERENCES Employee(EmpID)
);

SELECT @@VERSION AS DBMSVersion;
SELECT DB_NAME() AS DatabaseName;

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT * FROM Department;
SELECT * FROM Employee;
SELECT * FROM SalaryGrade;
SELECT * FROM Customer;
SELECT * FROM Orders;

SELECT 'Department' AS TableName, COUNT(*) AS TotalRecords FROM Department
UNION ALL
SELECT 'Employee', COUNT(*) FROM Employee
UNION ALL
SELECT 'SalaryGrade', COUNT(*) FROM SalaryGrade
UNION ALL
SELECT 'Customer', COUNT(*) FROM Customer
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders;
GO
