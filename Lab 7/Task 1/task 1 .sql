/*
Question: Run the Lab 5 and Lab 6 scripts if the tables are missing, then run Section 5.1 to create and fill the bill table.
*/

CREATE DATABASE IF NOT EXISTS hospitalDB;
USE hospitalDB;

-- Lab 5 & Lab 6 prerequisite tables if missing
CREATE TABLE IF NOT EXISTS doctor (
    staff_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100),
    capacity INT
);

INSERT IGNORE INTO doctor VALUES
    (1, 'Dr. Ahmed', 'Cardiology'),
    (4, 'Dr. Sara', 'Orthopedics');

INSERT IGNORE INTO ward VALUES
    (1, 'General Ward', 30),
    (2, 'Surgical Ward', 20),
    (3, 'ICU', 10);

-- Section 5.1: Create and fill the bill table
CREATE TABLE IF NOT EXISTS bill (
    bill_id INT PRIMARY KEY,
    staff_id INT NOT NULL,
    ward_id INT NOT NULL,
    bill_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2),
    FOREIGN KEY (staff_id) REFERENCES doctor(staff_id),
    FOREIGN KEY (ward_id) REFERENCES ward(ward_id)
);

INSERT IGNORE INTO bill VALUES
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
