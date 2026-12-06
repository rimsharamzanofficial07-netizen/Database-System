/*
Resolve an M:N relationship. A student enrols in many courses and a course has many students; each enrolment records a grade, a semester and an enrolment date. Create student, course and enrollment (bridge) tables with composite key, and insert at least four enrolments, one with a NULL grade. Attach a screenshot of the statements and their execution.
*/


CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    grade VARCHAR(5),
    semester VARCHAR(20),
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Ali'),
(2, 'Sara'),
(3, 'Ahmed');

INSERT INTO Course VALUES
(101, 'Database'),
(102, 'Programming');

INSERT INTO Enrollment VALUES
(1, 101, 'A', 'Semester 1', '2026-09-01'),
(1, 102, 'B', 'Semester 1', '2026-09-02'),
(2, 101, NULL, 'Semester 1', '2026-09-03'),
(3, 102, 'A', 'Semester 1', '2026-09-04');

SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;
