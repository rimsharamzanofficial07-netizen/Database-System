/*
Question: Write a query using an arithmetic expression with multiple operators (e.g., Salary + Bonus * 12) and another version using parentheses to force a different order. Compare the two results.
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

SELECT EmpName , Salary , Salary + Bonus * 12 AS TotalAmount
FROM Employees;

SELECT EmpName , Salary,  (Salary + Bonus) * 12 AS TotalAmount
FROM Employees;
