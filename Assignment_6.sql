CREATE DATABASE SchoolDB;
USE SchoolDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Subject VARCHAR(30),
    Mark INT
);

INSERT INTO Students VALUES
(101, 'Monesh', 'Maths', 85),
(102, 'Angel', 'Science', 92),
(103, 'David', 'English', 78),
(104, 'Sophia', 'Maths', 95),
(105, 'Mouli', 'Science', 88);

SELECT
    StudentID,
    StudentName,
    Subject,
    Mark,
    SUM(Mark) OVER(PARTITION BY Subject) AS TotalMarks
FROM Students;

# RANK Window Function
SELECT
    StudentID,
    StudentName,
    Subject,
    Mark,
    RANK() OVER(ORDER BY Mark DESC) AS RankNo
FROM Students;

#3. LEAD Window Function
SELECT
    StudentID,
    StudentName,
    Subject,
    Mark,
    LEAD(Mark) OVER(ORDER BY StudentID) AS NextStudentMark
FROM Students;