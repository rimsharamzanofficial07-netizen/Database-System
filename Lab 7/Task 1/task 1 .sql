/*
Run the Lab 5 and Lab 6 scripts if the tables are missing, then run Section 5.1 to create and fill the bill table. Attach a screenshot showing the statements and the successful execution messages.
*/


CREATE DATABASE IF NOT EXISTS hospitalDB;
USE hospitalDB;

CREATE TABLE ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(50) NOT NULL
);

CREATE TABLE salary_grade (
    grade VARCHAR(10) PRIMARY KEY,
    low_sal DECIMAL(10, 2) NOT NULL,
    high_sal DECIMAL(10, 2) NOT NULL
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    staff_type VARCHAR(20) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    supervisor_id INT NULL,
    CONSTRAINT fk_staff_supervisor
        FOREIGN KEY (supervisor_id) REFERENCES staff(staff_id)
);

CREATE TABLE doctor (
    staff_id INT PRIMARY KEY,
    specialty VARCHAR(50) NOT NULL,
    consultation_fee DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_doctor_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
        ON DELETE CASCADE
);

CREATE TABLE nurse (
    staff_id INT PRIMARY KEY,
    ward_id INT NOT NULL,
    shift VARCHAR(20) NOT NULL,
    CONSTRAINT fk_nurse_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_nurse_ward
        FOREIGN KEY (ward_id) REFERENCES ward(ward_id)
);

CREATE TABLE technician (
    staff_id INT PRIMARY KEY,
    lab_area VARCHAR(50) NOT NULL,
    shift VARCHAR(20) NOT NULL,
    CONSTRAINT fk_technician_staff
        FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
        ON DELETE CASCADE
);

INSERT INTO ward (ward_id, ward_name) VALUES
(1, 'Emergency'),
(2, 'Maternity'),
(3, 'ICU');

INSERT INTO salary_grade (grade, low_sal, high_sal) VALUES
('L1', 50000.00, 59999.99),
('L2', 60000.00, 99999.99),
('L3', 100000.00, 300000.00);

INSERT INTO staff (staff_id, name, staff_type, salary, supervisor_id) VALUES
(4, 'Noor Fatima', 'Doctor', 200000.00, NULL),
(1, 'Ali Raza', 'Doctor', 180000.00, 4),
(2, 'Sara Malik', 'Nurse', 65000.00, 4),
(3, 'Hamza Tariq', 'Technician', 55000.00, 1),
(5, 'Bilal Ahmed', 'Nurse', 60000.00, 2),
(6, 'Zainab Ali', 'Technician', 58000.00, 1);

INSERT INTO doctor (staff_id, specialty, consultation_fee) VALUES
(1, 'Cardiology', 3000.00),
(4, 'Neurology', 4500.00);

INSERT INTO nurse (staff_id, ward_id, shift) VALUES
(5, 1, 'Day'),
(2, 3, 'Night');

INSERT INTO technician (staff_id, lab_area, shift) VALUES
(3, 'Radiology', 'Day'),
(6, 'Pathology', 'Evening');

CREATE TABLE bill (
    bill_id INT PRIMARY KEY,
    staff_id INT NOT NULL,
    ward_id INT NOT NULL,
    bill_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    discount DECIMAL(10, 2),
    FOREIGN KEY (staff_id) REFERENCES doctor(staff_id),
    FOREIGN KEY (ward_id) REFERENCES ward(ward_id)
);

INSERT INTO bill VALUES
(101, 1, 1, '2026-01-05', 12000, NULL),
(102, 1, 3, '2026-01-12', 45000, 2000),
(103, 4, 3, '2026-01-20', 60000, NULL),
(104, 4, 2, '2026-02-02', 30000, 1500),
(105, 1, 1, '2026-02-10', 8000, NULL),
(106, 4, 3, '2026-02-18', 52000, 2500),
(107, 1, 2, '2026-03-03', 25000, NULL),
(108, 4, 1, '2026-03-09', 15000, 500),
(109, 1, 3, '2026-03-15', 70000, 3000),
(110, 4, 2, '2026-03-28', 22000, NULL);

SELECT * FROM bill;
