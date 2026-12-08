/*
Final Project: University Course Management System
Microsoft SQL Server / SSMS Edition
Requires SQL Server 2017+.

WARNING: This script drops and recreates UniversityDB.
Back up important data before running it.
*/

USE master;
GO
IF DB_ID(N'UniversityDB') IS NOT NULL
BEGIN
    ALTER DATABASE UniversityDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE UniversityDB;
END;
GO
CREATE DATABASE UniversityDB;
GO
USE UniversityDB;
GO

-- TABLE 1: Departments
CREATE TABLE Departments
(
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);
GO

-- TABLE 2: Students
CREATE TABLE Students
(
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);
GO

-- TABLE 3: Courses
CREATE TABLE Courses
(
    CourseID INT IDENTITY(101,1) PRIMARY KEY,
    CourseName VARCHAR(150) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits INT NOT NULL,
    CONSTRAINT FK_Courses_Departments
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
GO

-- TABLE 4: Instructors (Salary included for salary queries)
CREATE TABLE Instructors
(
    InstructorID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_Instructors_Departments
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
GO

-- TABLE 5: Enrollments
CREATE TABLE Enrollments
(
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    CONSTRAINT FK_Enrollments_Students
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT FK_Enrollments_Courses
        FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT UQ_Student_Course UNIQUE (StudentID, CourseID)
);
GO

-- INSERT: Departments
SET IDENTITY_INSERT Departments ON;
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Business Administration'),
(5, 'Electronics');
SET IDENTITY_INSERT Departments OFF;
GO

-- INSERT: Students
SET IDENTITY_INSERT Students ON;
INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Michael', 'Brown', 'michael.brown@email.com', '2001-03-12', '2022-08-01'),
(4, 'Emily', 'Davis', 'emily.davis@email.com', '2000-07-04', '2023-01-10'),
(5, 'David', 'Wilson', 'david.wilson@email.com', '1998-11-30', '2020-08-01'),
(6, 'Sarah', 'Connor', 'sarah.connor@email.com', '2002-02-14', '2023-08-01'),
(7, 'Robert', 'Chen', 'robert.chen@email.com', '2001-09-19', '2022-08-01'),
(8, 'Linda', 'Park', 'linda.park@email.com', '2000-12-05', '2024-01-15'),
(9, 'James', 'Miller', 'james.miller@email.com', '1999-06-22', '2021-08-01'),
(10, 'Priya', 'Sharma', 'priya.sharma@email.com', '2001-10-11', '2022-08-01'),
(11, 'Daniel', 'Garcia', 'daniel.garcia@email.com', '2000-04-28', '2023-08-01'),
(12, 'Sophia', 'Turner', 'sophia.turner@email.com', '2002-08-17', '2024-08-01');
SET IDENTITY_INSERT Students OFF;
GO

-- INSERT: Courses
SET IDENTITY_INSERT Courses ON;
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 4),
(102, 'Data Structures', 1, 3),
(103, 'Discrete Mathematics', 2, 4),
(104, 'Linear Algebra', 2, 3),
(105, 'Calculus I', 2, 4),
(106, 'Calculus II', 2, 4),
(107, 'Probability Theory', 2, 3),
(108, 'Classical Mechanics', 3, 4),
(109, 'Digital Circuits', 5, 3),
(110, 'Marketing Fundamentals', 4, 2);
SET IDENTITY_INSERT Courses OFF;
GO

-- INSERT: Instructors
SET IDENTITY_INSERT Instructors ON;
INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 72000.00),
(3, 'Carol', 'Martinez', 'carol.martinez@univ.com', 1, 95000.00),
(4, 'David', 'Kim', 'david.kim@univ.com', 3, 68000.00),
(5, 'Emma', 'Wright', 'emma.wright@univ.com', 2, 78000.00),
(6, 'Frank', 'Patel', 'frank.patel@univ.com', 4, 60000.00),
(7, 'Grace', 'Nguyen', 'grace.nguyen@univ.com', 1, 88000.00);
SET IDENTITY_INSERT Instructors OFF;
GO

-- INSERT: Enrollments
SET IDENTITY_INSERT Enrollments ON;
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 3, 101, '2022-08-01'),
(4, 4, 101, '2023-01-10'),
(5, 5, 102, '2020-08-01'),
(6, 6, 103, '2023-08-01'),
(7, 7, 101, '2022-08-01'),
(8, 7, 102, '2022-08-01'),
(9, 8, 104, '2024-01-15'),
(10, 9, 105, '2021-08-01'),
(11, 10, 101, '2022-08-01'),
(12, 10, 102, '2022-08-01'),
(13, 11, 106, '2023-08-01'),
(14, 12, 107, '2024-08-01'),
(15, 1, 102, '2022-08-01'),
(16, 3, 102, '2022-08-01'),
(17, 4, 103, '2023-01-10'),
(18, 6, 101, '2023-08-01'),
(19, 8, 105, '2024-01-15'),
(20, 9, 106, '2021-08-01');
SET IDENTITY_INSERT Enrollments OFF;
GO

/* SECTION 1: CRUD OPERATIONS */

-- Q1a CREATE: Add one sample row to each table.
INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES ('Nina', 'Patel', 'nina.patel@email.com', '2002-05-20', '2024-08-01');

INSERT INTO Courses (CourseName, DepartmentID, Credits)
VALUES ('Operating Systems', 1, 4);

-- These inserts create StudentID 13 and CourseID 111.
INSERT INTO Instructors (FirstName, LastName, Email, DepartmentID, Salary)
VALUES ('Henry', 'Ford', 'henry.ford@univ.com', 3, 66000.00);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES (13, 111, '2024-08-01');

INSERT INTO Departments (DepartmentName) VALUES ('Chemistry');
GO

-- Q1b READ
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;
GO

-- Q1c UPDATE
UPDATE Students SET Email = 'john.doe@university.edu' WHERE StudentID = 1;
UPDATE Courses SET Credits = 5 WHERE CourseID = 101;
UPDATE Instructors SET Salary = 90000.00 WHERE InstructorID = 1;
UPDATE Enrollments SET EnrollmentDate = '2022-08-15' WHERE EnrollmentID = 1;
UPDATE Departments SET DepartmentName = 'Computer Science & Engineering' WHERE DepartmentID = 1;
GO

-- Q1d DELETE examples (commented out to preserve sample data).
-- DELETE FROM Enrollments WHERE EnrollmentID = 4;
-- DELETE FROM Students WHERE StudentID = 13;
-- DELETE FROM Instructors WHERE InstructorID = 4;
-- DELETE FROM Courses WHERE CourseID = 111;
-- DELETE FROM Departments WHERE DepartmentID = 5;
GO

/* SECTION 2: FILTERING AND SORTING */

-- Q2 Students enrolled after 2022.
SELECT StudentID, CONCAT(FirstName, ' ', LastName) AS FullName, Email, EnrollmentDate
FROM Students
WHERE EnrollmentDate > '2022-12-31'
ORDER BY EnrollmentDate;
GO

-- Q3 Mathematics courses, maximum 5 rows (TOP replaces MySQL LIMIT).
SELECT TOP (5) c.CourseID, c.CourseName, d.DepartmentName, c.Credits
FROM Courses AS c
INNER JOIN Departments AS d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID;
GO

/* SECTION 3: AGGREGATIONS */

-- Q4 Courses with more than 5 enrolled students.
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses AS c
LEFT JOIN Enrollments AS e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5
ORDER BY StudentCount DESC;
GO

-- Q4 Variant: All courses and enrollment counts.
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses AS c
LEFT JOIN Enrollments AS e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY StudentCount DESC;
GO

-- Q5 Students enrolled in BOTH named courses.
SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS FullName, s.Email
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
INNER JOIN Courses AS c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName, s.Email
HAVING COUNT(DISTINCT c.CourseName) = 2;
GO

-- Q6 Students enrolled in EITHER named course.
SELECT DISTINCT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS FullName, s.Email
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
INNER JOIN Courses AS c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;
GO

-- Q7 Average credits for all courses.
SELECT ROUND(AVG(CAST(Credits AS DECIMAL(10,2))), 2) AS AverageCredits
FROM Courses;
GO

-- Q7 Bonus: Average credits by department.
SELECT d.DepartmentName, ROUND(AVG(CAST(c.Credits AS DECIMAL(10,2))), 2) AS AvgCredits
FROM Courses AS c
INNER JOIN Departments AS d ON c.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY AvgCredits DESC;
GO

-- Q8 Maximum instructor salary in Computer Science.
-- Department was renamed in Q1c, so use its updated name.
SELECT MAX(i.Salary) AS MaxInstructorSalary
FROM Instructors AS i
INNER JOIN Departments AS d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science & Engineering';
GO

-- Q8 Bonus: Instructor(s) receiving the maximum salary.
SELECT i.InstructorID, CONCAT(i.FirstName, ' ', i.LastName) AS InstructorName,
       i.Salary, d.DepartmentName
FROM Instructors AS i
INNER JOIN Departments AS d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science & Engineering'
  AND i.Salary =
  (
      SELECT MAX(i2.Salary)
      FROM Instructors AS i2
      INNER JOIN Departments AS d2 ON i2.DepartmentID = d2.DepartmentID
      WHERE d2.DepartmentName = 'Computer Science & Engineering'
  );
GO

-- Q9 Distinct students enrolled in each department.
SELECT d.DepartmentID, d.DepartmentName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Departments AS d
LEFT JOIN Courses AS c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments AS e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY StudentCount DESC;
GO

/* SECTION 4: JOINS */

-- Q10 INNER JOIN: Students and their courses.
SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
INNER JOIN Courses AS c ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;
GO

-- Q11 LEFT JOIN: All students, including students without courses.
SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students AS s
LEFT JOIN Enrollments AS e ON s.StudentID = e.StudentID
LEFT JOIN Courses AS c ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;
GO

/* SECTION 5: SUBQUERY */

-- Q12 Students enrolled in courses with more than 10 students.
-- Sample data has no course above this threshold; zero rows is expected.
SELECT DISTINCT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS FullName, s.Email
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
WHERE e.CourseID IN
(
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);
GO

-- Q12 Demonstration using a lower threshold (> 2).
SELECT DISTINCT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS FullName, s.Email
FROM Students AS s
INNER JOIN Enrollments AS e ON s.StudentID = e.StudentID
WHERE e.CourseID IN
(
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 2
)
ORDER BY s.StudentID;
GO

/* SECTION 6: DATE AND STRING FUNCTIONS */

-- Q13 Extract year and month. DATENAME replaces MySQL MONTHNAME.
SELECT StudentID, CONCAT(FirstName, ' ', LastName) AS FullName,
       EnrollmentDate, YEAR(EnrollmentDate) AS EnrollmentYear,
       MONTH(EnrollmentDate) AS EnrollmentMonth,
       DATENAME(MONTH, EnrollmentDate) AS EnrollmentMonthName,
       CONVERT(VARCHAR(4), YEAR(EnrollmentDate)) AS YearFormatted
FROM Students
ORDER BY EnrollmentDate;
GO

-- Q14 Concatenate instructor names.
SELECT InstructorID, FirstName, LastName,
       CONCAT(FirstName, ' ', LastName) AS FullName,
       CONCAT_WS(' ', FirstName, LastName) AS FullNameAlt,
       CONCAT(LastName, ', ', FirstName) AS NameLastFirst,
       UPPER(CONCAT(FirstName, ' ', LastName)) AS FullNameUpper
FROM Instructors
ORDER BY InstructorID;
GO

/* SECTION 7: WINDOW FUNCTIONS */

-- Q15 Running total of student enrollments.
SELECT e.EnrollmentID, e.EnrollmentDate, c.CourseID, c.CourseName, s.StudentID,
       COUNT(e.StudentID) OVER
       (
           ORDER BY e.EnrollmentDate, e.EnrollmentID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotalStudents
FROM Enrollments AS e
INNER JOIN Courses AS c ON e.CourseID = c.CourseID
INNER JOIN Students AS s ON e.StudentID = s.StudentID
ORDER BY e.EnrollmentDate, e.EnrollmentID;
GO

-- Q15 Bonus: Running total per course.
SELECT e.EnrollmentID, c.CourseID, c.CourseName, e.EnrollmentDate,
       COUNT(e.StudentID) OVER
       (
           PARTITION BY c.CourseID
           ORDER BY e.EnrollmentDate, e.EnrollmentID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotalPerCourse
FROM Enrollments AS e
INNER JOIN Courses AS c ON e.CourseID = c.CourseID
ORDER BY c.CourseID, e.EnrollmentDate, e.EnrollmentID;
GO

/* SECTION 8: CASE EXPRESSIONS */

-- Q16 Senior = enrolled more than four calendar years ago; otherwise Junior.
SELECT StudentID, CONCAT(FirstName, ' ', LastName) AS FullName,
       EnrollmentDate, CAST(GETDATE() AS DATE) AS Today,
       DATEDIFF(DAY, EnrollmentDate, CAST(GETDATE() AS DATE)) AS DaysSinceEnrollment,
       CAST(DATEDIFF(DAY, EnrollmentDate, CAST(GETDATE() AS DATE)) / 365.0
            AS DECIMAL(10,2)) AS YearsSinceEnrollment,
       CASE
           WHEN EnrollmentDate < DATEADD(YEAR, -4, CAST(GETDATE() AS DATE))
               THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students
ORDER BY EnrollmentDate;
GO

-- Q16 Bonus: Count students in each level.
-- Repeat CASE in GROUP BY because SQL Server cannot group by this SELECT alias.
SELECT
    CASE
        WHEN EnrollmentDate < DATEADD(YEAR, -4, CAST(GETDATE() AS DATE))
            THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel,
    COUNT(*) AS StudentCount
FROM Students
GROUP BY
    CASE
        WHEN EnrollmentDate < DATEADD(YEAR, -4, CAST(GETDATE() AS DATE))
            THEN 'Senior'
        ELSE 'Junior'
    END;
GO

-- END OF UNIVERSITY COURSE MANAGEMENT SYSTEM
