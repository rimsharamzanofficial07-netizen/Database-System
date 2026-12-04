/*
Question: Write a query that concatenates EmpName and Department into a single column named EmployeeSummary.
*/

CREATE TABLE Employees(
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    Bonus DECIMAL(10,2) NULL
);

INSERT INTO Employees VALUES(1, 'Rimsha Ramzan', 'IET', 75000, 5000);
INSERT INTO Employees VALUES(2, 'Ali Haroon', 'IET', 5000, NULL);
INSERT INTO Employees VALUES(3, 'Samra Fatima', 'IET', 75000, 5000);

SELECT EmpName, Department , Salary , CONCAT(EmpName, '-' , Department) AS EmployeeSummary
FROM Employees;
