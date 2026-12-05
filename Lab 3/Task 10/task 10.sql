/*
Question: (External views and responsible access): Create a view named Dept_Directory that shows only EmpName and Department (no salary). Using the labuser account from Lab 1, grant SELECT on the view only, then explain in your report why this view is more appropriate than giving labuser access to the whole Employees table.
*/

-- Create view exposing only EmpName and Department
CREATE VIEW Dept_Directory AS
SELECT EmpName, Department
FROM Employees;

-- Verify view output
SELECT * FROM Dept_Directory;

-- Grant SELECT on the view only to labuser
GRANT SELECT ON CompanyDf.Dept_Directory
TO 'labuser'@'localhost';

-- Verify granted privileges
SHOW GRANTS FOR 'labuser'@'localhost';

-- Test view access
SELECT * FROM Dept_Directory;

-- Test direct table access (restricted if SELECT on Employees is not granted)
SELECT * FROM Employees;
