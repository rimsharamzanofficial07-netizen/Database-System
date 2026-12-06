/*
1: Open your SQL tool and run the script in Section 6.1 to create the staff, doctor, nurse and technician tables. 
Attach a screenshot showing the statements and the successful execution messages.
*/

DROP DATABASE IF EXISTS HOSPITALDB;
CREATE DATABASE HOSPITALDB;
GO
USE HOSPITALDB;
GO
CREATE TABLE Staff(
  staff_id INT PRIMARY KEY,
  name VARCHAR(50)NOT NULL,
  hire_date DATE NOT NULL,
  staff_type VARCHAR(50)NOT NULL,
    CHECK (staff_type IN('DOCTOR', 'NURSE', 'TECH')),
  salary DECIMAL(10 , 2)NOT NULL,
  comission DECIMAL(10 , 2),
  mobile VARCHAR(15),
  phone VARCHAR(15)
);
CREATE TABLE DOCTOR(
  staff_id INT PRIMARY KEY,
  specialty VARCHAR(50),
  license_no VARCHAR(20),
  consultaion_fee DECIMAL(10 , 2),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
      ON DELETE CASCADE
);
CREATE TABLE NURSE(
  staff_id INT PRIMARY KEY,
  ward_id INT,
  shift VARCHAR(30),
  cert_level VARCHAR(50),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
      ON DELETE CASCADE
);
CREATE TABLE TECH(
  staff_id INT PRIMARY KEY,
  lab_area VARChAR(30),
  equipment_certified CHAR(1),
  shift VARCHAR(10),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
      ON DELETE CASCADE
);
