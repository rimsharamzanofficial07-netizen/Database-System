/*
Question: Write a SELECT query that filters employees using a WHERE clause 
(for example, employees in a specific department) and sorts the result using ORDER BY.
Attach a screenshot of the query and its output.
*/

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

SELECT *
FROM Employees
WHERE Department = 'IET'
ORDER BY Salary DESC;
