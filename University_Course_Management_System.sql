

CREATE DATABASE IF NOT EXISTS university_management;
USE university_management;

-- Drop tables in child-to-parent order so this script can be rerun.
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Departments;


-- 1. TABLE CREATION


CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE NOT NULL
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits INT NOT NULL,
    CONSTRAINT fk_courses_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    CONSTRAINT chk_courses_credits CHECK (Credits > 0)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    CONSTRAINT uq_student_course UNIQUE (StudentID, CourseID)
);

-- 2. SAMPLE DATA FROM THE ASSIGNMENT

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students
    (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

INSERT INTO Instructors
    (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 65000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 60000.00);

INSERT INTO Enrollments
    (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');


-- 3. CRUD OPERATIONS

-- STUDENTS
SELECT * FROM Students;

 INSERT INTO Students VALUES (3, 'Alex', 'Brown', 'alex.brown@email.com', '2001-03-12', '2023-08-01');

 UPDATE Students SET Email = 'john.doe@univ.com' WHERE StudentID = 1;

 DELETE FROM Students WHERE StudentID = 3;

-- COURSES
SELECT * FROM Courses;

 INSERT INTO Courses VALUES (103, 'Database Systems', 1, 4);

UPDATE Courses SET Credits = 5 WHERE CourseID = 101;

DELETE FROM Courses WHERE CourseID = 103;

-- INSTRUCTORS
SELECT * FROM Instructors;

 INSERT INTO Instructors
VALUES (3, 'Carol', 'White', 'carol.white@univ.com', 1, 62000.00);

 UPDATE Instructors SET Salary = 68000.00 WHERE InstructorID = 1;

 DELETE FROM Instructors WHERE InstructorID = 3;

-- ENROLLMENTS
SELECT * FROM Enrollments;

 INSERT INTO Enrollments VALUES (3, 1, 102, '2023-01-10');

 UPDATE Enrollments SET EnrollmentDate = '2023-01-15' WHERE EnrollmentID = 1;

 DELETE FROM Enrollments WHERE EnrollmentID = 3;

-- DEPARTMENTS
SELECT * FROM Departments;

 INSERT INTO Departments VALUES (3, 'Physics');

 UPDATE Departments
 SET DepartmentName = 'Applied Mathematics'
 WHERE DepartmentID = 2;

 DELETE FROM Departments WHERE DepartmentID = 3;

-- 4. QUERIES TO PERFORM (1-16)

-- 1. Perform CRUD operations on all tables.

-- 2. Retrieve students who enrolled after 2022.
SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';

-- 3. Retrieve courses offered by the Mathematics department,
--    with a limit of 5 courses.

SELECT c.CourseID, c.CourseName, c.Credits, d.DepartmentName
FROM Courses AS c
INNER JOIN Departments AS d
    ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseName
LIMIT 5;

-- 4. Get the number of students enrolled in each course,
--    filtering for courses with more than 5 students.
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses AS c
INNER JOIN Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- 5. Find students enrolled in both Introduction to SQL
--    and Data Structures.
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN Courses AS c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- 6. Find students enrolled in either Introduction to SQL
--    or Data Structures.
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN Courses AS c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- 7. Calculate the average number of credits for all courses.
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 8. Find the maximum salary of instructors in the Computer Science department.
SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors AS i
INNER JOIN Departments AS d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9. Count the number of students enrolled in each department.
SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments AS d
LEFT JOIN Courses AS c
    ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 10. INNER JOIN: Retrieve students and their corresponding courses.
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseID, c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN Courses AS c
    ON e.CourseID = c.CourseID;

-- 11. LEFT JOIN: Retrieve all students and their corresponding
--     courses, if any.
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students AS s
LEFT JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
LEFT JOIN Courses AS c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentID;

-- 12. Subquery: Find students enrolled in courses that have  more than 10 students.
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);

-- 13. Extract the year from the EnrollmentDate of students.
SELECT StudentID, FirstName, LastName,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14. Concatenate the instructor's first and last name.
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;

-- 15. Calculate the running total of students enrolled in courses.
SELECT EnrollmentID, StudentID, CourseID, EnrollmentDate,
       COUNT(*) OVER (
           ORDER BY EnrollmentDate, EnrollmentID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotalEnrollments
FROM Enrollments;

-- 16. Label students as Senior or Junior based on their enrollment date. More than 4 years old = Senior; otherwise = Junior.
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
               THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;

