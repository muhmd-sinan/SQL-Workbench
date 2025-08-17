create database db_university;
use db_university;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 18),
    department VARCHAR(25),
    email VARCHAR(100) 
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(25) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 5),
    department VARCHAR(25)
);

CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

select * from students;
select * from courses;
select * from enrollments;


INSERT INTO 
students (student_id, student_name, age, department, email)
 VALUES
(101, 'Meera', 20, 'Computer Science', 'meera@gmail.com'),
(102, 'Varma', 21, 'Computer Science', 'varma@outlook.com'),
(103, 'Menon', 22, 'Business', 'menon@gmail.com'),
(104, 'Rahul', 23, 'Mechanical', 'rahul@yahoo.com'),
(105, 'Das', 24, 'Electrical', 'das@gmail.com');

INSERT INTO 
courses (course_id, course_name, credits, department)
 VALUES
(11, 'Python', 4, 'Computer Science'),
(12, 'Machine Learning', 5, 'Computer Science'),
(13, 'Finance', 3, 'Business'),
(14, 'Mechanics', 4, 'Mechanical'),
(15, 'Power', 5, 'Electrical');

INSERT INTO 
enrollments (enroll_id, student_id, course_id, semester, grade)
 VALUES
(1008, 101, 11, 1, 'A'),
(1009, 102, 12, 4, 'B+'),
(1010, 101, 12, 1, 'A'),
(1011, 102, 11, 4, 'B'),
(1012, 103, 13, 2, 'C'),
(1013, 104, 14, 1, 'A'),
(1014, 105, 15, 3, 'A');

SELECT 
s.student_name, c.course_name, e.semester
FROM 
enrollments e
INNER JOIN 
students s ON e.student_id = s.student_id
INNER JOIN 
courses c ON e.course_id = c.course_id;
    
SELECT 
s.student_name, c.course_name, c.credits
FROM 
enrollments e
JOIN 
students s ON e.student_id = s.student_id
JOIN 
courses c ON e.course_id = c.course_id
WHERE 
s.department = 'Computer Science' AND c.credits > 3;
    
SELECT 
department, COUNT(student_id) AS total_students
FROM 
students
GROUP BY 
department;
    
    #################################
SELECT 
    s.student_name, 
    COUNT(e.course_id) AS course_count
FROM 
    enrollments e
JOIN 
    students s ON e.student_id = s.student_id
GROUP BY 
    s.student_id, s.student_name
HAVING 
    COUNT(e.course_id) > 2;
    ####################################
    
    
SELECT 
    c.course_name, 
    COUNT(e.enroll_id) AS total_enrollments
FROM 
    enrollments e
JOIN 
    courses c ON e.course_id = c.course_id
GROUP BY 
    c.course_id
ORDER BY 
    total_enrollments DESC
LIMIT 1;

SELECT 
c.course_name,AVG(ASCII(e.grade)) AS avg_grade_ascii
FROM 
enrollments e
JOIN 
courses c ON e.course_id = c.course_id
GROUP BY 
c.course_id;

SELECT * FROM students s
LEFT JOIN 
enrollments e ON s.student_id = e.student_id
WHERE 
e.enroll_id IS NULL;
    
    
SELECT * FROM students
WHERE email LIKE '%@gmail.com';

CREATE VIEW high_credit_courses AS
SELECT * FROM courses
WHERE credits > 3;

select * from high_credit_courses;

DELIMITER $$
CREATE FUNCTION course_count(student_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
	SELECT COUNT(*) INTO total
    FROM enrollments
    WHERE enrollments.student_id = student_id;

    RETURN total;
END$$
DELIMITER ;

select course_count(101);

DELIMITER $$

CREATE PROCEDURE get_student_courses(IN stud_id INT)
BEGIN
    SELECT 
        s.student_name,
        c.course_id,
        c.course_name,
        c.credits,
        c.department
    FROM 
        enrollments e
    JOIN 
        students s ON e.student_id = s.student_id
    JOIN 
        courses c ON e.course_id = c.course_id
    WHERE 
        s.student_id = stud_id;
END$$

DELIMITER ;

call get_student_courses(101);