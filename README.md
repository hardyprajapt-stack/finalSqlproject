# finalSqlproject
University Course Management System is a MySQL database project that manages students, departments, instructors, courses, and enrollments. It demonstrates SQL concepts such as DDL, DML, CRUD operations, joins, subqueries, aggregate functions, and window functions for efficient data management and analysis.


# 🎓 University Course Management System — SQL Project

> A complete **MySQL Database Management & SQL Analytics Project** for managing university departments, students, instructors, courses, and student enrollments.

![MySQL](https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge\&logo=mysql)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
![Project](https://img.shields.io/badge/Project-University%20CMS-purple?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

---

## 📌 Project Overview

The **University Course Management System (UniversityCMS)** is a relational database project developed using **MySQL and SQL**.

The main purpose of this project is to design and implement a university database that can store and manage information related to:

* 🏢 University Departments
* 👨‍🎓 Students
* 👨‍🏫 Instructors
* 📚 Courses
* 📝 Student Enrollments

The project demonstrates the complete SQL workflow, starting from **database creation and table design** and continuing through **data insertion, CRUD operations, filtering, sorting, aggregation, joins, subqueries, string functions, date functions, CASE statements, and window functions**.

This project is designed as a practical SQL portfolio project for demonstrating database management and data analysis skills.

---

# 🎯 Project Objectives

The major objectives of this project are:

1. Create a structured relational university database.
2. Design tables using primary keys and foreign keys.
3. Establish relationships between different entities.
4. Insert realistic sample university data.
5. Perform CRUD operations.
6. Retrieve students based on enrollment dates.
7. Find courses belonging to specific departments.
8. Analyze student enrollment by course.
9. Find students enrolled in multiple courses.
10. Calculate average course credits.
11. Analyze instructor salaries.
12. Analyze students across departments.
13. Demonstrate INNER JOIN and LEFT JOIN.
14. Use subqueries for advanced filtering.
15. Extract years from dates.
16. Concatenate instructor names.
17. Use SQL window functions.
18. Categorize students using CASE statements.
19. Demonstrate practical SQL skills used in data analysis and database management.

---

# 🗂️ Database Information

**Database Name:**

```sql
UniversityCMS
```

The database contains **5 main tables**:

```text
Departments
     │
     ├───────────────┐
     │               │
     ▼               ▼
Instructors       Courses
                     │
                     ▼
                Enrollments
                     ▲
                     │
                     │
                  Students
```

---

# 🏗️ Database Schema

## 1️⃣ Departments Table

The `Departments` table stores information about university departments.

### Columns

| Column         | Data Type    | Description                  |
| -------------- | ------------ | ---------------------------- |
| DepartmentID   | INT          | Unique department identifier |
| DepartmentName | VARCHAR(100) | Name of the department       |

### Primary Key

```text
DepartmentID
```

### Sample Departments

* Computer Science
* Mathematics
* Physics
* English Literature
* Business Administration

---

# 2️⃣ Students Table

The `Students` table stores student personal and enrollment information.

### Columns

| Column         | Data Type    | Description                |
| -------------- | ------------ | -------------------------- |
| StudentID      | INT          | Unique student identifier  |
| FirstName      | VARCHAR(50)  | Student first name         |
| LastName       | VARCHAR(50)  | Student last name          |
| Email          | VARCHAR(100) | Unique student email       |
| BirthDate      | DATE         | Student date of birth      |
| EnrollmentDate | DATE         | University enrollment date |

### Constraints

```sql
PRIMARY KEY
UNIQUE
NOT NULL
```

The `Email` column is unique so that duplicate student email addresses cannot be inserted.

---

# 3️⃣ Instructors Table

The `Instructors` table stores information about university instructors.

### Columns

| Column       | Data Type     | Description                       |
| ------------ | ------------- | --------------------------------- |
| InstructorID | INT           | Unique instructor identifier      |
| FirstName    | VARCHAR(50)   | Instructor first name             |
| LastName     | VARCHAR(50)   | Instructor last name              |
| Email        | VARCHAR(100)  | Unique instructor email           |
| Salary       | DECIMAL(10,2) | Instructor salary                 |
| DepartmentID | INT           | Department assigned to instructor |

### Relationship

```text
Instructors.DepartmentID
        ↓
Departments.DepartmentID
```

This creates a relationship between instructors and departments.

---

# 4️⃣ Courses Table

The `Courses` table stores university course information.

### Columns

| Column       | Data Type    | Description                    |
| ------------ | ------------ | ------------------------------ |
| CourseID     | INT          | Unique course identifier       |
| CourseName   | VARCHAR(100) | Name of course                 |
| DepartmentID | INT          | Department offering the course |
| Credits      | INT          | Course credit value            |
| InstructorID | INT          | Instructor teaching the course |

### Relationships

```text
Courses.DepartmentID
        ↓
Departments.DepartmentID
```

and

```text
Courses.InstructorID
        ↓
Instructors.InstructorID
```

---

# 5️⃣ Enrollments Table

The `Enrollments` table connects students with courses.

This is an important table because one student can enroll in multiple courses and one course can have multiple students.

### Columns

| Column         | Data Type | Description                  |
| -------------- | --------- | ---------------------------- |
| EnrollmentID   | INT       | Unique enrollment identifier |
| StudentID      | INT       | Student enrolled in course   |
| CourseID       | INT       | Course selected by student   |
| EnrollmentDate | DATE      | Enrollment date              |

### Relationships

```text
Enrollments.StudentID
        ↓
Students.StudentID
```

```text
Enrollments.CourseID
        ↓
Courses.CourseID
```

---

# 🔗 Entity Relationship Structure

The database follows a relational structure:

```text
                    ┌──────────────────────┐
                    │     Departments      │
                    ├──────────────────────┤
                    │ DepartmentID (PK)    │
                    │ DepartmentName       │
                    └──────────┬───────────┘
                               │
                 ┌─────────────┴─────────────┐
                 │                           │
                 ▼                           ▼
      ┌──────────────────┐        ┌──────────────────┐
      │   Instructors    │        │     Courses      │
      ├──────────────────┤        ├──────────────────┤
      │ InstructorID PK  │        │ CourseID PK      │
      │ FirstName        │        │ CourseName       │
      │ LastName         │        │ DepartmentID FK  │
      │ Email            │        │ Credits          │
      │ Salary           │        │ InstructorID FK  │
      │ DepartmentID FK  │        └────────┬─────────┘
      └──────────────────┘                 │
                                           │
                                           ▼
                                ┌────────────────────┐
                                │    Enrollments     │
                                ├────────────────────┤
                                │ EnrollmentID PK    │
                                │ StudentID FK       │
                                │ CourseID FK        │
                                │ EnrollmentDate     │
                                └─────────┬──────────┘
                                          │
                                          ▼
                                ┌────────────────────┐
                                │      Students      │
                                ├────────────────────┤
                                │ StudentID PK       │
                                │ FirstName          │
                                │ LastName           │
                                │ Email              │
                                │ BirthDate          │
                                │ EnrollmentDate     │
                                └────────────────────┘
```

---

# 🛠️ SQL Concepts Demonstrated

This project covers a wide range of SQL concepts:

### Database & DDL

* `CREATE DATABASE`
* `USE`
* `CREATE TABLE`
* `PRIMARY KEY`
* `FOREIGN KEY`
* `AUTO_INCREMENT`
* `NOT NULL`
* `UNIQUE`

### DML

* `INSERT`
* `UPDATE`
* `DELETE`

### DQL

* `SELECT`
* `WHERE`
* `ORDER BY`
* `GROUP BY`
* `HAVING`
* `LIMIT`
* `DISTINCT`

### SQL Joins

* `INNER JOIN`
* `LEFT JOIN`

### Advanced SQL

* Subqueries
* Aggregate functions
* Date functions
* String functions
* `CASE`
* Window functions

### Aggregate Functions

* `COUNT()`
* `AVG()`
* `MAX()`
* `SUM()`
* `ROUND()`

### Date Functions

* `YEAR()`
* `CURDATE()`
* `TIMESTAMPDIFF()`

### String Functions

* `CONCAT()`

---

# 📦 Section 1 — Database Creation

The first step is creating the database.

```sql
CREATE DATABASE IF NOT EXISTS UniversityCMS;
USE UniversityCMS;
```

### Explanation

`CREATE DATABASE IF NOT EXISTS` creates the database only if it does not already exist.

`USE UniversityCMS` selects the database so that all following tables and queries are executed inside it.

---

# 🏗️ Section 2 — Table Creation

Five relational tables are created:

```text
Departments
Students
Instructors
Courses
Enrollments
```

Primary keys uniquely identify records.

Foreign keys connect related tables.

For example:

```text
Departments → Instructors
Departments → Courses
Instructors → Courses
Students → Enrollments
Courses → Enrollments
```

This structure reduces unnecessary duplicate data and maintains relationships between entities.

---

# 📥 Section 3 — Data Insertion

Sample records are inserted into all five tables.

### Departments

5 departments are inserted.

### Students

8 initial students are inserted.

### Instructors

5 instructors are inserted.

### Courses

10 courses are inserted.

### Enrollments

16 student-course enrollment records are inserted.

---

# 🔧 Data Corrections Applied

During project development, two important data issues were corrected.

## Correction 1 — Business Ethics Instructor

The `Business Ethics` course originally had a `NULL` instructor.

It was assigned:

```text
InstructorID = 5
```

which corresponds to instructor:

```text
Eva Green
```

---

## Correction 2 — Course IDs

The original enrollment data referenced course IDs such as:

```text
101
102
103
```

However, the `Courses` table uses `AUTO_INCREMENT`, so the actual CourseIDs are:

```text
1–10
```

Therefore, enrollment records were corrected to use the actual CourseIDs.

This prevents foreign-key constraint errors.

---

# 🔄 Section 4 — CRUD Operations

CRUD stands for:

```text
C → Create
R → Read
U → Update
D → Delete
```

---

## 🟢 CREATE

A new student is added:

```sql
INSERT INTO Students
(FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('Liam', 'Scott', 'liam.scott@email.com',
 '2003-04-10', '2024-08-01');
```

This demonstrates how new records can be added to the database.

---

## 🔵 READ

All records can be retrieved using:

```sql
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Departments;
SELECT * FROM Enrollments;
```

This demonstrates basic data retrieval.

---

## 🟡 UPDATE

Student email:

```sql
UPDATE Students
SET Email = 'john.updated@email.com'
WHERE StudentID = 1;
```

Course credits:

```sql
UPDATE Courses
SET Credits = 5
WHERE CourseID = 1;
```

Instructor salary:

```sql
UPDATE Instructors
SET Salary = 95000.00
WHERE InstructorID = 4;
```

These queries demonstrate how existing records can be modified.

---

## 🔴 DELETE

The temporary test student is removed:

```sql
DELETE FROM Students
WHERE Email = 'liam.scott@email.com';
```

This demonstrates deletion of a specific record using a condition.

---

# 🔎 QUERY 2 — Students Who Enrolled After 2022

```sql
SELECT
    StudentID,
    FirstName,
    LastName,
    Email,
    EnrollmentDate
FROM Students
WHERE EnrollmentDate > '2022-12-31'
ORDER BY EnrollmentDate ASC;
```

### Purpose

Find students whose university enrollment date is after 2022.

### Concepts

* `WHERE`
* Date filtering
* `ORDER BY`
* Ascending sorting

---

# 📚 QUERY 3 — Courses in Mathematics Department

```sql
SELECT
    c.CourseID,
    c.CourseName,
    c.Credits
FROM Courses c
JOIN Departments d
    ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;
```

### Purpose

Retrieve Mathematics department courses.

### Concepts

* Table aliases
* `JOIN`
* `WHERE`
* `LIMIT`

---

# 👥 QUERY 4 — Number of Students Per Course

```sql
SELECT
    c.CourseName,
    COUNT(e.StudentID) AS TotalStudents
FROM Enrollments e
JOIN Courses c
    ON e.CourseID = c.CourseID
GROUP BY c.CourseName
HAVING COUNT(e.StudentID) > 5;
```

### Purpose

Find courses that have more than 5 enrolled students.

### Important SQL Concept

`WHERE` filters individual rows before grouping.

`HAVING` filters groups after aggregation.

Here:

```sql
HAVING COUNT(e.StudentID) > 5
```

means only courses with more than 5 students are returned.

---

# 🔀 QUERY 5 — Students Enrolled in BOTH Courses

The query finds students enrolled in:

```text
Introduction to SQL
AND
Data Structures
```

```sql
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
WHERE s.StudentID IN
(
    SELECT e.StudentID
    FROM Enrollments e
    JOIN Courses c
        ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Introduction to SQL'
)
AND s.StudentID IN
(
    SELECT e.StudentID
    FROM Enrollments e
    JOIN Courses c
        ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Data Structures'
);
```

### Purpose

Identify students who satisfy both course enrollment conditions.

### Concepts

* Subqueries
* `IN`
* Multiple conditions
* Logical `AND`

---

# 🔀 QUERY 6 — Students Enrolled in EITHER Course

```sql
SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
JOIN Enrollments e
    ON s.StudentID = e.StudentID
JOIN Courses c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN
(
    'Introduction to SQL',
    'Data Structures'
)
ORDER BY s.StudentID;
```

### Purpose

Find students enrolled in either:

* Introduction to SQL
* Data Structures

`DISTINCT` prevents duplicate students from appearing when a student is enrolled in both courses.

---

# 📊 QUERY 7 — Average Course Credits

```sql
SELECT
    ROUND(AVG(Credits), 2) AS AverageCredits
FROM Courses;
```

### Purpose

Calculate the average number of credits across all courses.

### Concepts

```text
AVG()   → Average
ROUND() → Rounds result
```

---

# 💰 QUERY 8 — Maximum Salary in Computer Science

```sql
SELECT
    MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';
```

### Purpose

Find the highest instructor salary in the Computer Science department.

### Concepts

* `MAX()`
* `JOIN`
* Filtering by department

---

# 🏢 QUERY 9 — Number of Students Per Department

```sql
SELECT
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Enrollments e
JOIN Courses c
    ON e.CourseID = c.CourseID
JOIN Departments d
    ON c.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY TotalStudents DESC;
```

### Purpose

Calculate the number of unique students associated with each department through their course enrollments.

### Concepts

* Multiple joins
* `COUNT(DISTINCT ...)`
* `GROUP BY`
* `ORDER BY DESC`

---

# 🔗 QUERY 10 — INNER JOIN: Students and Courses

```sql
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName,
    e.EnrollmentDate
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentID = e.StudentID
INNER JOIN Courses c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentID;
```

### Purpose

Display students together with the courses they are enrolled in.

### INNER JOIN

An `INNER JOIN` returns matching records from the related tables.

In this case:

```text
Students
    ↓
Enrollments
    ↓
Courses
```

Only students having matching enrollment records appear.

---

# 🔗 QUERY 11 — LEFT JOIN: All Students With Courses

```sql
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName,
    e.EnrollmentDate
FROM Students s
LEFT JOIN Enrollments e
    ON s.StudentID = e.StudentID
LEFT JOIN Courses c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentID;
```

### Purpose

Show every student, including students who may not have any course enrollment.

### Difference From INNER JOIN

```text
INNER JOIN
→ Only matching records

LEFT JOIN
→ All records from the left table
→ Matching records from the right table
→ NULL when no match exists
```

---

# 🧠 QUERY 12 — Students in Courses With More Than 10 Students

```sql
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
WHERE s.StudentID IN
(
    SELECT e.StudentID
    FROM Enrollments e
    WHERE e.CourseID IN
    (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);
```

### Purpose

Identify students enrolled in courses containing more than 10 students.

### Concepts

* Nested subqueries
* `GROUP BY`
* `HAVING`
* `IN`

This demonstrates advanced filtering using multiple levels of queries.

---

# 📅 QUERY 13 — Extract Enrollment Year

```sql
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students
ORDER BY EnrollmentYear;
```

### Purpose

Extract the year from each student's enrollment date.

For example:

```text
2022-08-01 → 2022
2023-08-01 → 2023
```

### Concept

```sql
YEAR()
```

is a MySQL date function used to extract the year from a date.

---

# 👨‍🏫 QUERY 14 — Concatenate Instructor Full Name

```sql
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    Email,
    Salary
FROM Instructors
ORDER BY InstructorID;
```

### Purpose

Combine first name and last name into a single full-name column.

Example:

```text
Alice + Johnson
       ↓
Alice Johnson
```

### Concept

```sql
CONCAT()
```

---

# 📈 QUERY 15 — Running Total of Students Per Course

```sql
SELECT
    c.CourseName,
    COUNT(e.StudentID) AS StudentsInCourse,
    SUM(COUNT(e.StudentID))
        OVER (ORDER BY c.CourseID) AS RunningTotal
FROM Enrollments e
JOIN Courses c
    ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY c.CourseID;
```

### Purpose

Calculate the number of students in each course and maintain a cumulative running total.

### Example Concept

If course counts were:

```text
Course A → 3
Course B → 4
Course C → 2
```

Running total becomes:

```text
Course A → 3
Course B → 7
Course C → 9
```

### Advanced SQL Concept

This query uses a **Window Function**:

```sql
SUM(...) OVER(...)
```

Window functions allow calculations across related rows without collapsing the result into a single row.

---

# 🧑‍🎓 QUERY 16 — Student Level Classification

```sql
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(
            YEAR,
            EnrollmentDate,
            CURDATE()
        ) > 4
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students
ORDER BY EnrollmentDate;
```

### Purpose

Classify students based on the number of years since their enrollment date.

### Logic

```text
Years since enrollment > 4
             ↓
          Senior

Otherwise
             ↓
          Junior
```

### Concepts

* `CASE`
* `WHEN`
* `THEN`
* `ELSE`
* `CURDATE()`
* `TIMESTAMPDIFF()`

---

# 📚 Complete Query Coverage

| Query    | Topic                       | SQL Concept           |
| -------- | --------------------------- | --------------------- |
| Query 2  | Recent students             | WHERE + Date          |
| Query 3  | Mathematics courses         | JOIN + LIMIT          |
| Query 4  | Students per course         | GROUP BY + HAVING     |
| Query 5  | Both courses                | Subqueries + AND      |
| Query 6  | Either course               | IN + DISTINCT         |
| Query 7  | Average credits             | AVG + ROUND           |
| Query 8  | Maximum salary              | MAX + JOIN            |
| Query 9  | Students per department     | Multiple JOIN + COUNT |
| Query 10 | Student-course relationship | INNER JOIN            |
| Query 11 | All students                | LEFT JOIN             |
| Query 12 | Large courses               | Nested Subquery       |
| Query 13 | Enrollment year             | YEAR                  |
| Query 14 | Full instructor name        | CONCAT                |
| Query 15 | Running total               | Window Function       |
| Query 16 | Student classification      | CASE + Date Functions |

---

# 🧩 SQL Skills Demonstrated

This project demonstrates practical knowledge of:

### Basic SQL

```text
SELECT
FROM
WHERE
ORDER BY
LIMIT
DISTINCT
```

### Data Manipulation

```text
INSERT
UPDATE
DELETE
```

### Database Design

```text
CREATE DATABASE
CREATE TABLE
PRIMARY KEY
FOREIGN KEY
UNIQUE
NOT NULL
AUTO_INCREMENT
```

### Data Analysis

```text
COUNT()
AVG()
MAX()
SUM()
ROUND()
GROUP BY
HAVING
```

### Relationships

```text
INNER JOIN
LEFT JOIN
Multiple JOINs
```

### Advanced SQL

```text
Subqueries
Nested Subqueries
Window Functions
CASE Statements
Date Functions
String Functions
```

---

# 📊 Key Database Relationships

## Department → Instructor

One department can have multiple instructors.

```text
Departments 1 ──────── N Instructors
```

---

## Department → Course

One department can offer multiple courses.

```text
Departments 1 ──────── N Courses
```

---

## Instructor → Course

An instructor can be assigned to courses.

```text
Instructors 1 ──────── N Courses
```

---

## Student → Enrollment

A student can have multiple enrollment records.

```text
Students 1 ──────── N Enrollments
```

---

## Course → Enrollment

A course can have multiple students enrolled.

```text
Courses 1 ──────── N Enrollments
```

Therefore, students and courses form a **many-to-many relationship** through the `Enrollments` table.

```text
Students
   │
   │ 1:N
   ▼
Enrollments
   ▲
   │ N:1
   │
Courses
```

---

# 🔐 Database Constraints Used

## PRIMARY KEY

Uniquely identifies every record.

Example:

```sql
StudentID INT PRIMARY KEY
```

---

## FOREIGN KEY

Creates relationships between tables.

Example:

```sql
FOREIGN KEY (DepartmentID)
REFERENCES Departments(DepartmentID)
```

---

## UNIQUE

Prevents duplicate email addresses.

```sql
Email VARCHAR(100) UNIQUE NOT NULL
```

---

## NOT NULL

Requires a value.

Example:

```sql
FirstName VARCHAR(50) NOT NULL
```

---

## AUTO_INCREMENT

Automatically generates sequential IDs.

Example:

```sql
StudentID INT PRIMARY KEY AUTO_INCREMENT
```

---

# 🛠️ How to Run This Project

## Step 1 — Install MySQL

Install any MySQL-compatible environment such as:

* MySQL Server
* MySQL Workbench

---

## Step 2 — Open MySQL Workbench

Open MySQL Workbench and connect to your local MySQL server.

---

## Step 3 — Create a New SQL Tab

Click:

```text
SQL Editor
      ↓
New SQL Tab
```

---

## Step 4 — Paste the SQL Script

Copy the complete `.sql` project file and paste it into the SQL editor.

---

## Step 5 — Execute Database Creation

Run:

```sql
CREATE DATABASE IF NOT EXISTS UniversityCMS;
USE UniversityCMS;
```

---

## Step 6 — Create Tables

Execute the table creation section.

The following tables will be created:

```text
Departments
Students
Instructors
Courses
Enrollments
```

---

## Step 7 — Insert Data

Execute the INSERT statements.

The sample data will populate all five tables.

---

## Step 8 — Verify Tables

Run:

```sql
SHOW TABLES;
```

Expected tables:

```text
Departments
Students
Instructors
Courses
Enrollments
```

---

## Step 9 — Check Data

For example:

```sql
SELECT * FROM Students;
```

and:

```sql
SELECT * FROM Courses;
```

---

## Step 10 — Run Analytical Queries

Run Query 2 through Query 16 individually to understand the output of each SQL concept.

---

# 📁 Recommended GitHub Repository Structure

```text
University-Course-Management-System/
│
├── UniversityCMS.sql
│
├── README.md
│
└── screenshots/
    ├── database.png
    ├── students.png
    ├── courses.png
    ├── enrollments.png
    └── query-results.png
```

---

# 💼 Why This Project Is Useful for a Data Analyst

Although this is a database management project, it also demonstrates important skills required for a **Data Analyst**.

A Data Analyst frequently needs to:

```text
Understand database structure
        ↓
Identify relationships
        ↓
Write SQL queries
        ↓
Filter data
        ↓
Aggregate data
        ↓
Join multiple tables
        ↓
Create business metrics
        ↓
Find patterns
        ↓
Communicate insights
```

This project provides practice for several of those steps.

---

# 🧠 Business Questions Answered

The database can be used to answer questions such as:

### Student Analysis

* Which students enrolled after 2022?
* When did students enroll?
* How many years have students been enrolled?
* Which students are classified as Senior or Junior?

### Course Analysis

* Which courses belong to Mathematics?
* How many students are enrolled in each course?
* Which courses have more than a specific number of students?
* What is the average number of course credits?

### Department Analysis

* How many students are associated with each department?
* Which instructors belong to each department?
* Which courses are offered by each department?

### Instructor Analysis

* What is the highest instructor salary in Computer Science?
* What are instructor full names and salaries?
* Which courses are assigned to instructors?

### Enrollment Analysis

* Which students are enrolled in SQL?
* Which students are enrolled in Data Structures?
* Which students are enrolled in both courses?
* Which students belong to courses with high enrollment?

---

# 📈 Data Analysis Workflow Used

The overall project follows a practical SQL workflow:

```text
1. Database Creation
        ↓
2. Table Design
        ↓
3. Primary & Foreign Keys
        ↓
4. Data Insertion
        ↓
5. Data Validation
        ↓
6. CRUD Operations
        ↓
7. Filtering
        ↓
8. Aggregation
        ↓
9. Joins
        ↓
10. Subqueries
        ↓
11. Date & String Functions
        ↓
12. Window Functions
        ↓
13. Business-Oriented Analysis
```

---

# ⭐ Project Highlights

### 🏢 Relational Database

Designed a multi-table university management system using relational database principles.

### 🔗 Foreign-Key Relationships

Connected departments, instructors, courses, students, and enrollments.

### 🔄 CRUD Implementation

Demonstrated:

```text
CREATE
READ
UPDATE
DELETE
```

### 📊 Analytical SQL

Used:

```text
COUNT
AVG
MAX
SUM
GROUP BY
HAVING
```

### 🔍 Advanced Queries

Implemented:

```text
Subqueries
Nested Queries
INNER JOIN
LEFT JOIN
Window Functions
CASE Statements
```

### 📅 Date Analysis

Used:

```text
YEAR()
CURDATE()
TIMESTAMPDIFF()
```

### 🧾 String Processing

Used:

```text
CONCAT()
```

---

# 🧪 Data Validation

Foreign keys help maintain referential integrity.

For example, an enrollment cannot reference a course ID that does not exist in the `Courses` table.

This project specifically corrected the enrollment records so that they reference the actual automatically generated course IDs.

---

# 🚀 Possible Future Improvements

The current project can be extended into a more complete university analytics system.

Possible improvements include:

### 1. Student Grades

Create a new table:

```text
Grades
```

with:

```text
StudentID
CourseID
Marks
Grade
ExamDate
```

### 2. Attendance

Create:

```text
Attendance
```

to track student attendance.

### 3. Course Capacity

Add:

```text
MaximumCapacity
```

to the `Courses` table.

### 4. Semester Management

Add semester information:

```text
Semester
AcademicYear
```

### 5. Performance Analysis

Analyze:

```text
Average marks
Highest marks
Lowest marks
Pass percentage
Grade distribution
```

### 6. Power BI Dashboard

The SQL database could be connected to Power BI to create a university analytics dashboard containing:

```text
Total Students
Total Courses
Total Instructors
Students by Department
Students by Course
Course Enrollment
Instructor Salary Analysis
Enrollment Trends
```

### 7. Advanced SQL

Future versions can include:

```text
CTEs
Views
Stored Procedures
Triggers
Indexes
Transactions
Advanced Window Functions
Query Optimization
```

---

# 📌 Project Learning Outcomes

After completing this project, the following SQL concepts are practiced:

* Database creation
* Relational database design
* Table creation
* Primary keys
* Foreign keys
* Data constraints
* Data insertion
* Data updating
* Data deletion
* Data retrieval
* Filtering
* Sorting
* Grouping
* Aggregation
* Joins
* Subqueries
* Nested queries
* Date functions
* String functions
* Conditional logic
* Window functions
* Running totals
* Data validation
* Basic business analysis

---

# 🎓 Portfolio Skills

This project demonstrates practical skills in:

```text
SQL
MySQL
Database Design
Data Cleaning & Validation
Data Retrieval
Data Analysis
Relational Data Modeling
Business Question Analysis
Advanced SQL
```

---

# 🏆 Final Project Summary

The **University Course Management System** is a complete SQL-based relational database project that demonstrates how university-related data can be structured, connected, managed, and analyzed.

The project covers the complete journey from:

```text
Database Creation
        ↓
Table Design
        ↓
Relationships
        ↓
Data Insertion
        ↓
CRUD Operations
        ↓
SQL Queries
        ↓
Data Analysis
        ↓
Advanced SQL
```

The project combines fundamental and advanced SQL concepts into one practical database system and provides a strong foundation for further work in **Data Analytics, SQL, Business Intelligence, and Database Management**.

---

# 👨‍💻 Author

**Hardik Kumawat**

🎯 Aspiring Data Analyst

### Skills

```text
SQL | Excel | Power BI | Python | Data Analytics
```

---

# 📬 Project Type

```text
Project: University Course Management System
Database: MySQL
Language: SQL
Category: Data Analytics / Database Management
Level: Beginner → Intermediate
Status: Completed
```

---

# ⭐ If You Like This Project

If this project helped you understand SQL database design and analytics, feel free to explore the repository and use the project as a learning reference.

**More SQL + Data Analytics projects coming soon.** 📊🚀
