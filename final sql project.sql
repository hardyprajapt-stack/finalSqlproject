
--   UNIVERSITY COURSE MANAGEMENT SYSTEM
--   Final Project - Complete SQL Implementation



-- SECTION 1: DATABASE CREATION


CREATE DATABASE IF NOT EXISTS UniversityCMS;
USE UniversityCMS;



-- SECTION 2: TABLE CREATION (DDL)


-- Table 1: Departments
CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
);

-- Table 2: Students
CREATE TABLE Students (
    StudentID      INT PRIMARY KEY AUTO_INCREMENT,
    FirstName      VARCHAR(50)  NOT NULL,
    LastName       VARCHAR(50)  NOT NULL,
    Email          VARCHAR(100) UNIQUE NOT NULL,
    BirthDate      DATE,
    EnrollmentDate DATE
);

-- Table 3: Instructors
CREATE TABLE Instructors (
    InstructorID   INT PRIMARY KEY AUTO_INCREMENT,
    FirstName      VARCHAR(50)  NOT NULL,
    LastName       VARCHAR(50)  NOT NULL,
    Email          VARCHAR(100) UNIQUE NOT NULL,
    Salary         DECIMAL(10,2),
    DepartmentID   INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Table 4: Courses
CREATE TABLE Courses (
    CourseID       INT PRIMARY KEY AUTO_INCREMENT,
    CourseName     VARCHAR(100) NOT NULL,
    DepartmentID   INT,
    Credits        INT,
    InstructorID   INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);

-- Table 5: Enrollments
CREATE TABLE Enrollments (
    EnrollmentID   INT PRIMARY KEY AUTO_INCREMENT,
    StudentID      INT,
    CourseID       INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
);



-- SECTION 3: INSERT DATA


-- Insert Departments (IDs will be 1 to 5)
INSERT INTO Departments (DepartmentName) VALUES
('Computer Science'),
('Mathematics'),
('Physics'),
('English Literature'),
('Business Administration');

-- Insert Students (IDs will be 1 to 8)
INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
('John',    'Doe',      'john.doe@email.com',      '2000-01-15', '2022-08-01'),
('Jane',    'Smith',    'jane.smith@email.com',    '1999-05-25', '2021-08-01'),
('Alice',   'Brown',    'alice.brown@email.com',   '2001-03-10', '2023-08-01'),
('Bob',     'Wilson',   'bob.wilson@email.com',    '2000-07-22', '2019-08-01'),
('Charlie', 'Davis',    'charlie.davis@email.com', '1998-11-30', '2018-08-01'),
('Emily',   'Johnson',  'emily.j@email.com',       '2002-02-14', '2023-08-01'),
('Michael', 'Taylor',   'michael.t@email.com',     '1999-09-05', '2020-08-01'),
('Sophia',  'Martinez', 'sophia.m@email.com',      '2001-06-18', '2022-08-01');

-- Insert Instructors (IDs will be 1 to 5)
INSERT INTO Instructors (FirstName, LastName, Email, Salary, DepartmentID) VALUES
('Alice', 'Johnson', 'alice.johnson@univ.com', 75000.00, 1),
('Bob',   'Lee',     'bob.lee@univ.com',       82000.00, 2),
('Carol', 'White',   'carol.white@univ.com',   68000.00, 3),
('David', 'King',    'david.king@univ.com',    90000.00, 1),
('Eva',   'Green',   'eva.green@univ.com',     71000.00, 4);

-- Insert Courses (IDs will be 1 to 10)
-- FIX: Business Ethics InstructorID was NULL - assigned InstructorID = 5
INSERT INTO Courses (CourseName, DepartmentID, Credits, InstructorID) VALUES
('Introduction to SQL',  1, 3, 1),
('Data Structures',      2, 4, 2),
('Database Management',  1, 3, 4),
('Calculus I',           2, 4, 2),
('Physics Fundamentals', 3, 3, 3),
('English Composition',  4, 2, 5),
('Business Ethics',      5, 3, 5),
('Machine Learning',     1, 4, 1),
('Linear Algebra',       2, 3, 2),
('Modern Literature',    4, 2, 5);

-- Insert Enrollments
-- FIX: Original code used CourseID 101,102,103 etc. which do not exist.
-- Correct CourseIDs are 1 to 10 (set by AUTO_INCREMENT above)
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, '2022-08-01'),
(2, 2, '2021-08-01'),
(1, 3, '2022-08-01'),
(3, 1, '2023-08-01'),
(4, 1, '2019-08-01'),
(5, 1, '2018-08-01'),
(6, 1, '2023-08-01'),
(7, 2, '2020-08-01'),
(8, 3, '2022-08-01'),
(1, 2, '2022-08-01'),
(2, 3, '2021-08-01'),
(3, 4, '2023-08-01'),
(4, 5, '2019-08-01'),
(5, 6, '2018-08-01'),
(6, 8, '2023-08-01'),
(7, 9, '2020-08-01');



-- SECTION 4: CRUD OPERATIONS


-- (A) CREATE - Add new student
INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES ('Liam', 'Scott', 'liam.scott@email.com', '2003-04-10', '2024-08-01');

-- (B) READ - Select all records
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Departments;
SELECT * FROM Enrollments;

-- (C) UPDATE
-- FIX: Original used CourseID = 101 which does not exist. Corrected to CourseID = 1
UPDATE Students
SET Email = 'john.updated@email.com'
WHERE StudentID = 1;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 1;

UPDATE Instructors
SET Salary = 95000.00
WHERE InstructorID = 4;

-- (D) DELETE - Remove test student
DELETE FROM Students
WHERE Email = 'liam.scott@email.com';



-- QUERY 2: Students who enrolled after 2022


SELECT StudentID, FirstName, LastName, Email, EnrollmentDate
FROM Students
WHERE EnrollmentDate > '2022-12-31'
ORDER BY EnrollmentDate ASC;



-- QUERY 3: Courses in Mathematics department (max 5)


SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;



-- QUERY 4: Number of students per course (more than 5 students)


SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseName
HAVING COUNT(e.StudentID) > 5;



-- QUERY 5: Students enrolled in BOTH
--           'Introduction to SQL' AND 'Data Structures'


SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Introduction to SQL'
)
AND s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Data Structures'
);



-- QUERY 6: Students enrolled in EITHER
--           'Introduction to SQL' OR 'Data Structures'


SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;



-- QUERY 7: Average credits of all courses


SELECT ROUND(AVG(Credits), 2) AS AverageCredits
FROM Courses;



-- QUERY 8: Maximum salary in Computer Science department


SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';



-- QUERY 9: Number of students per department


SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Enrollments e
JOIN Courses     c ON e.CourseID     = c.CourseID
JOIN Departments d ON c.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY TotalStudents DESC;


-- ============================================================
-- QUERY 10: INNER JOIN - Students and their courses
-- ============================================================

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName,
    e.EnrollmentDate
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses     c ON e.CourseID  = c.CourseID
ORDER BY s.StudentID;



-- QUERY 11: LEFT JOIN - All students with courses (if any)


SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName,
    e.EnrollmentDate
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses     c ON e.CourseID  = c.CourseID
ORDER BY s.StudentID;



-- QUERY 12: Students in courses with more than 10 students


SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    WHERE e.CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);



-- QUERY 13: Extract enrollment year from students


SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students
ORDER BY EnrollmentYear;



-- QUERY 14: Concatenate instructor full name


SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    Email,
    Salary
FROM Instructors
ORDER BY InstructorID;



-- QUERY 15: Running total of students per course (Window Function)


SELECT
    c.CourseName,
    COUNT(e.StudentID) AS StudentsInCourse,
    SUM(COUNT(e.StudentID)) OVER (ORDER BY c.CourseID) AS RunningTotal
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY c.CourseID;



-- QUERY 16: Label students as Senior or Junior


SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4
            THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students
ORDER BY EnrollmentDate;