# Student Tracker – Student Management System

## 📌 Project Overview

**Student Tracker** is a MySQL-based Student Management System designed to efficiently manage student academic information, departments, faculty details, courses, enrollments, attendance records, and grades.

The project demonstrates practical database management skills by implementing relational database concepts and SQL queries to perform data manipulation, retrieval, analysis, and reporting.

It provides a structured approach to managing academic records while maintaining relationships between multiple database tables through primary keys and foreign key constraints.

## 🎯 Project Objectives

- Design and implement a relational database for student management.
- Store and manage student and faculty information.
- Maintain department and course records.
- Track student enrollments and attendance.
- Manage student grades and academic performance.
- Retrieve meaningful information using SQL queries.
- Perform academic data analysis using aggregate functions and joins.

## 🛠️ Technologies Used

| Technology                           | Purpose                                 |
| ------------------------------------ | --------------------------------------- |
| MySQL                                | Relational Database Management          |
| SQL                                  | Database Creation and Query Execution   |
| MySQL Workbench / MySQL Command Line | Query Execution and Database Management |

## 🗄️ Database Structure

**Database Name:** `Student_Tracker`

The database consists of seven interconnected tables:

| Table Name  | Description                                            |
| ----------- | ------------------------------------------------------ |
| Students    | Stores student personal and admission information.     |
| Departments | Maintains department details.                          |
| Faculty     | Stores faculty information and department assignments. |
| Courses     | Maintains course details and assigned faculty.         |
| Enrollments | Records student course enrollments.                    |
| Attendance  | Tracks student attendance status.                      |
| Grades      | Stores student marks and grades.                       |

## ✨ Key Features

### 1. Student Management

- Store student personal information.
- Maintain email addresses and contact details.
- Update student information.
- Delete records of students who have dropped out.

### 2. Department Management

- Maintain department records.
- Associate students and faculty with departments.
- Calculate the number of students in each department.

### 3. Faculty and Course Management

- Store faculty information.
- Assign faculty members to courses.
- Retrieve course and faculty information.
- Identify courses without assigned faculty.

### 4. Enrollment Management

- Record student course enrollments.
- Retrieve students who are not enrolled in any course.
- Maintain enrollment dates.

### 5. Attendance Management

- Record attendance using three statuses:
  - Present
  - Absent
  - Late
- Calculate attendance percentages.
- Identify students with low attendance.
- Categorize attendance records.

### 6. Grade and Performance Management

- Store marks obtained by students.
- Identify highest and lowest marks in each course.
- Calculate average marks.
- Rank students based on their marks.
- Classify student performance using conditional statements.

## 📚 SQL Concepts Implemented

This project covers the following SQL concepts:

**Database Operations**

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- UPDATE
- DELETE
- TRUNCATE

**Data Retrieval**

- SELECT
- WHERE
- ORDER BY
- DISTINCT
- LIMIT

**Aggregate Functions**

- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()

**Joins**

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN logic using UNION

**Advanced SQL Concepts**

- Subqueries
- GROUP BY
- HAVING
- CASE statements
- Window Functions
- RANK()
- OVER()
- Running Totals

**String and Date Functions**

- UPPER()
- TRIM()
- MONTH()
- DATEDIFF()
- DATE_FORMAT()
- CURDATE()

## 📊 Project Tasks and Analysis

The project includes multiple SQL practice tasks covering:

1. Database and table creation.
2. Inserting, updating, and deleting records.
3. Retrieving students based on department.
4. Identifying top-performing students.
5. Calculating attendance percentages.
6. Analyzing student academic performance.
7. Department-wise student count.
8. Course-wise average, highest, and lowest marks.
9. Retrieving records using different joins.
10. Working with subqueries and date functions.
11. Ranking students and calculating running totals.
12. Categorizing student performance using CASE statements.

## ⚙️ How to Run the Project

**Step 1: Install MySQL**

Install MySQL Server or MySQL Workbench on your system.

**Step 2: Open the SQL File**

Open the `Student_Tracker.sql` file in MySQL Workbench or MySQL Command Line.

**Step 3: Execute the Database Script**

Run the database creation and table creation queries.

**Step 4: Insert Records**

Execute the INSERT statements to populate the database with sample records.

**Step 5: Execute SQL Queries**

Run the SELECT, UPDATE, DELETE, JOIN, aggregate, and advanced SQL queries to explore the database.

## 📁 Project Structure

```text
SQL_practical_exam/
│
├── Student_Tracker.sql
└── README.md
```

## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational database schemas.
- Creating tables with primary and foreign key constraints.
- Managing structured data using MySQL.
- Writing SQL queries for data analysis.
- Understanding relationships between multiple tables.
- Applying joins, subqueries, and aggregate functions.
- Using window functions for ranking and analytical operations.
- Extracting meaningful insights from academic records.

## 👩‍💻 Author

**Vaidika Ghoghari**

BCA Graduate | Aspiring IT Professional

- GitHub: [Vaidika Ghoghari](https://github.com/vaidika-ghoghari)
- LinkedIn Profile – [Vaidika Ghoghari](https://www.linkedin.com/in/vaidika-ghoghari-2196a534a/?utm_source=chatgpt.com)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**Project Name:** Student Tracker – Student Management System
**Domain:** Database Management System
**Database:** MySQL
