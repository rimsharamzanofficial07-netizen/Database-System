-- 2: Insert the sample data from Section 6.2 and run SELECT * on all four tables. Attach a screenshot of the queries and their output.


USE HOSPITALDB;

INSERT INTO staff VALUES (1, 'Ali Raza', DATE '2019-03-15', 'DOCTOR', 180000, 20000, '0300-1111111', NULL);
INSERT INTO staff VALUES (2, 'Sara Malik', DATE '2020-07-01', 'NURSE', 65000, NULL, NULL, '042-3555111');
INSERT INTO staff VALUES (3, 'Hamza Tariq', DATE '2021-01-10', 'TECH', 55000, NULL, NULL, NULL);
INSERT INTO staff VALUES (4, 'Noor Fatima', DATE '2018-11-20', 'DOCTOR', 200000, 35000, '0321-2222222', '042-3666222');
INSERT INTO staff VALUES (5, 'Bilal Ahmed', DATE '2022-05-05', 'NURSE', 60000, 5000, '0333-4444444', NULL);
INSERT INTO staff VALUES (6, 'Zainab Ali', DATE '2023-02-14', 'TECH', 58000, NULL, NULL, '042-3777333');

INSERT INTO doctor VALUES (1, 'Cardiology', 'LIC-1001', 3000);
INSERT INTO doctor VALUES (4, 'Neurology', NULL, 4500);

INSERT INTO nurse VALUES (2, 3, 'Night', 'Senior');
INSERT INTO nurse VALUES (5, 1, 'Day', 'Junior');

INSERT INTO technician VALUES (3, 'Radiology', 'Y', 'Day');
INSERT INTO technician VALUES (6, 'Pathology', 'N', 'Evening');

SELECT * FROM staff;
SELECT * FROM doctor;
SELECT * FROM nurse;
SELECT * FROM technician;
