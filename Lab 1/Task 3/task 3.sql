/*
Question: Create a new table named Departments with columns DeptID (primary key), DeptName, and Location. Attach a screenshot of the CREATE TABLE statement and its successful execution.
*/

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

INSERT INTO Departments (DeptID, DeptName, Location)
VALUES
(1, 'IT', 'Lahore'),
(2, 'HR', 'Islamabad'),
(3, 'Finance', 'Karachi'),
(4, 'Marketing', 'Lahore'),
(5, 'Management', 'Rawalpindi');

SELECT * FROM Departments;
