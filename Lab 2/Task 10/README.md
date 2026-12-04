**Use DESCRIBE / DESC (or INFORMATION_SCHEMA / sp_help) to display the structure of any second table from Experiment No. 1 (e.g., Departments),
and compare it with the structure of Employees.**

### Comparison: `Department` vs. `Employees`
**Number of Columns:**
Department has 3 columns (`DepID`, `DepName`, `Location`),
whereas `Employees` has 5 columns (`EMPLID`, `EMPNAME`, `Department`, `Salary`, `Bonus`)
**Primary Keys:**
Both tables define a single `INT PRIMARY KEY` (`DepID` in `Department` and `EMPLID` in `Employees`)
**Data Types:**
`Department` uses `INT` and `VARCHAR(50)`, while `Employees` uses `INT`, `VARCHAR(50)`, `VARCHAR(10)`,
and `DECIMAL(10, 2)` for financial fields (`Salary` and `Bonus`), with `Bonus` explicitly allowing NULL values.
<img width="975" height="450" alt="image" src="https://github.com/user-attachments/assets/9b6b0b6f-daca-4f73-ac64-abfb6fe81d64" />
<img width="975" height="600" alt="image" src="https://github.com/user-attachments/assets/6f05b646-a7f6-4da7-8cf8-7c70dd96506d" />
<img width="520" height="167" alt="image" src="https://github.com/user-attachments/assets/184813f8-2fe3-4c17-b966-93db2e71eb2c" />
<img width="975" height="128" alt="image" src="https://github.com/user-attachments/assets/16340190-de84-4009-81bd-47771a5b6974" />
<img width="975" height="87" alt="image" src="https://github.com/user-attachments/assets/ee8b4d27-7fbd-4754-9d16-bd47eca12cf0" />
<img width="624" height="121" alt="image" src="https://github.com/user-attachments/assets/a225609b-e9aa-4a9b-a71d-6a59a7aa48e5" />
<img width="975" height="193" alt="image" src="https://github.com/user-attachments/assets/072e348d-43c0-4861-9357-19a98e46e80e" />
