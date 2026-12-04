/*
Question: Add a new column named Email (VARCHAR) to the Employees table using an ALTER TABLE statement.
Attach a screenshot of the query and confirmation that the column was added.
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

ALTER TABLE Employees
ADD Email VARCHAR(100);

UPDATE Employees
SET Email = 'rimsha@gmail.com'
WHERE EmpID = 1;

UPDATE Employees
SET Email = 'ali@gmail.com'
WHERE EmpID = 2;

UPDATE Employees
SET Email = 'samra@gmail.com'
WHERE EmpID = 3;

UPDATE Employees
SET Email = 'fatima@gmail.com'
WHERE EmpID = 4;

UPDATE Employees
SET Email = 'hassan@gmail.com'
WHERE EmpID = 5;

SELECT *
FROM Employees;
