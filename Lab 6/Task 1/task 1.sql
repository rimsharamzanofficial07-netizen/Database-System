/*
1: Run the Lab 5 script if the tables are missing, then run Sections 5.1 and 5.2 to create ward and salary_grade and to add the supervisor links. Attach a screenshot showing the statements and the successful execution messages.
*/

USE HOSPITALDB;

CREATE TABLE IF NOT EXISTS ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(30) NOT NULL,
    floor_no INT
);

CREATE TABLE IF NOT EXISTS salary_grade (
    grade VARCHAR(2) PRIMARY KEY,
    low_sal DECIMAL(10, 2) NOT NULL,
    high_sal DECIMAL(10, 2) NOT NULL
);

INSERT IGNORE INTO ward VALUES (1, 'Emergency', 1);
INSERT IGNORE INTO ward VALUES (2, 'Maternity', 2);
INSERT IGNORE INTO ward VALUES (3, 'ICU', 3);

INSERT IGNORE INTO salary_grade VALUES ('L1', 0, 59999.99);
INSERT IGNORE INTO salary_grade VALUES ('L2', 60000, 149999.99);
INSERT IGNORE INTO salary_grade VALUES ('L3', 150000, 999999.99);

ALTER TABLE nurse
ADD CONSTRAINT fk_nurse_ward
FOREIGN KEY (ward_id) REFERENCES ward(ward_id);

UPDATE nurse SET ward_id = 1 WHERE staff_id = 2;
UPDATE nurse SET ward_id = 2 WHERE staff_id = 5;

ALTER TABLE staff ADD supervisor_id INT;

UPDATE staff SET supervisor_id = 4 WHERE staff_id IN (1, 2);
UPDATE staff SET supervisor_id = 1 WHERE staff_id IN (3, 6);
UPDATE staff SET supervisor_id = 2 WHERE staff_id = 5;

ALTER TABLE staff
ADD CONSTRAINT fk_staff_sup
FOREIGN KEY (supervisor_id) REFERENCES staff(staff_id);

SELECT * FROM staff;
SELECT * FROM doctor;
SELECT * FROM nurse;
SELECT * FROM technician;
SELECT * FROM ward;
SELECT * FROM salary_grade;
