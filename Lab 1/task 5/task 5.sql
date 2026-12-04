/*
Question: Update the salary of any one employee using an UPDATE statement, 
then delete any one record using a DELETE statement.
Attach a screenshot of both queries and their results.
*/

DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (
    EmpID INT,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    Salary INT
);

INSERT INTO Employees VALUES
(1, 'Rimsha', 'IET', 70000),
(2, 'Ali Haroon', 'IET', 55000),
(3, 'Samra', 'IET', 20000),
(4, 'Fatima', 'IET', 5000),
(5, 'Hassan', 'IT', 55000);

UPDATE Employees
SET Salary = 75000
WHERE EmpID = 1;

DELETE FROM Employees
WHERE EmpID = 4;

SELECT *
FROM Employees;
