/*
Question: Write a query that displays EmpName and Salary with the column headings 
'Employee Name' and 'Annual Salary' (aliases containing spaces).
*/

CREATE TABLE Employees(
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2) NULL
);

INSERT INTO Employees VALUES(1, 'Rimsha Ramzan', 'IET', 75000, 5000);
INSERT INTO Employees VALUES(2, 'Ali Haroon', 'IET', 75000, 5000);
INSERT INTO Employees VALUES(3, 'Samra Fatima', 'IET', 75000, 6000);

SELECT EmpName AS 'Employee Name',
    Salary AS 'Annual Salary'
FROM Employees;
