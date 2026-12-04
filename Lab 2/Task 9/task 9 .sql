/*
Insert a new employee row with a NULL Bonus, then write a query that identifies which employees have a NULL bonus using IS NULL.
*/

CREATE TABLE Employees
(
    EMPLID INT PRIMARY KEY,
    EMPNAME VARCHAR(50),
    Department VARCHAR(10),
    Salary DECIMAL(10, 2),
    Bonus DECIMAL(10, 2)NULL
);

INSERT INTO Employees VALUES(1, 'RimshA Ramzan', 'IET', 50000, 1000);
INSERT INTO Employees VALUES(2, 'Ali Haroon', 'IET', 50000, 1000);
INSERT INTO Employees VALUES(3, 'Samra Fatima', 'IET', 50000, NULL);

SELECT CONCAT('Employee: ', EMPNAME) AS Employee
FROM Employees
WHERE Bonus IS NULL;
