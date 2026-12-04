/*
Question: Create a new login/user for the database (for example, a user named 'labuser' with a password) 
and grant it SELECT permission on the Employees table.Attach a screenshot confirming the user was created.
*/

CREATE USER 'labuser'@'localhost'
IDENTIFIED BY 'Lab@12345';

GRANT SELECT ON employees
TO 'labuser'@'localhost';

SHOW GRANTS FOR 'labuser'@'localhost';
