/*
Question: Write and execute a SQL query to create a database named CompanyDB and a table named Employees with the columns shown in the example above (Section 4), then attach a screenshot of the query and its successful execution message.
*/

-- Create a database
CREATE DATABASE CompanyDB;

-- Switch to the database
USE CompanyDB;

-- Create a table
CREATE TABLE Employees (
    EmpID      INT PRIMARY KEY,
    EmpName    VARCHAR(50),
    Department VARCHAR(30),
    Salary     DECIMAL(10,2)
);

-- Insert a record
INSERT INTO Employees VALUES (10, 'Rimsha Ramzan', 'IET', 150000);

-- Query all records
SELECT * FROM Employees;
