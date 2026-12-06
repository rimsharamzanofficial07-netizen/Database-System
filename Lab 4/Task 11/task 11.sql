/*
Implement your university design from Home Task 2 as CREATE TABLE statements with primary keys, foreign keys 
and ON DELETE CASCADE where an entity is weak. Attach a screenshot of the statements and their successful execution.
*/
CREATE DATABASE UniversityDl;
USE UniversityDl;

-- Table 1: Department
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);

-- Table 2: Instructor
CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY,
    InstructorName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    DeptID INT NOT NULL,
    FOREIGN KEY (DeptID)
        REFERENCES Department(DeptID)
);

-- Table 3: Student
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Program VARCHAR(100)
);

-- Table 4: Course
CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Credits INT,
    InstructorID INT NOT NULL,
    FOREIGN KEY (InstructorID)
        REFERENCES Instructor(InstructorID)
);

-- Table 5: Enrollment (weak/associative entity with ON DELETE CASCADE)
CREATE TABLE Enrollment (
    StudentID INT,
    CourseID INT,
    Grade VARCHAR(5),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID)
        ON DELETE CASCADE,
    FOREIGN KEY (CourseID)
        REFERENCES Course(CourseID)
        ON DELETE CASCADE
);

USE UniversityDl;
SHOW TABLES;
DESCRIBE Enrollment;
