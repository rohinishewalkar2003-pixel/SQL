   -- STUDENT
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    course VARCHAR(50), 
    gender VARCHAR(10)
);

INSERT INTO students (id, name, email, phone, course, gender) VALUES
(1, 'Rohini Shewalkar', 'rohini@gmail.com', '9876543210', 'BTech CSE', 'Female'),
(2, 'Omkar Patil', 'omkar@gmail.com', '9876543211', 'BTech IT', 'Male'),
(3, 'Amit Deshmukh', 'amit@gmail.com', '9876543212', 'BTech CSE', 'Male'),
(4, 'Sneha Jadhav', 'sneha@gmail.com', '9876543213', 'BTech ECE', 'Female'),
(5, 'Vaishnavi Ghodake', 'vaishnavi@gmail.com', '9876543214', 'BTech CSE', 'Female');


-- ADMISSION
CREATE TABLE admissions (
    id INT PRIMARY KEY,
    student_id INT,
    admission_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(id)
);

INSERT INTO admissions (id, student_id, admission_date, status) VALUES
(1, 1, '2023-07-10', 'Active'),
(2, 2, '2023-07-12', 'Active'),
(3, 3, '2023-07-15', 'Active'),
(4, 4, '2023-07-18', 'Active'),
(5, 5, '2023-07-20', 'Active');


-- UNIVERSITY
CREATE TABLE university (
    id INT PRIMARY KEY,
    university_name VARCHAR(100),
    course VARCHAR(50),
    department VARCHAR(50)
);

INSERT INTO university (id, university_name, course, department) VALUES
(1, 'Savitribai Phule Pune University', 'BTech', 'Computer Science'),
(2, 'Savitribai Phule Pune University', 'BTech', 'Information Technology'),
(3, 'Mumbai University', 'BTech', 'Computer Science'),
(4, 'Mumbai University', 'BTech', 'Electronics'),
(5, 'Shivaji University', 'BTech', 'Computer Science');


-- TPO
CREATE TABLE tpo (
    id INT PRIMARY KEY,
    student_id INT,
    company VARCHAR(100),
    job_role VARCHAR(50),
    package DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(id)
);

INSERT INTO tpo (id, student_id, company, job_role, package, status) VALUES
(1, 1, 'TCS', 'Software Developer', 6.50, 'Selected'),
(2, 2, 'Infosys', 'System Engineer', 5.50, 'Selected'),
(3, 3, 'Wipro', 'Software Engineer', 5.00, 'Selected'),
(4, 4, 'Accenture', 'Developer', 6.00, 'Selected'),
(5, 5, 'Cognizant', 'Programmer Analyst', 5.50, 'Selected');


-- COMPANY
CREATE TABLE companies (
    id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(50),
    job_role VARCHAR(50),
    package DECIMAL(10,2)
);

INSERT INTO companies (id, company_name, location, job_role, package) VALUES
(1, 'TCS', 'Pune', 'Software Developer', 6.50),
(2, 'Infosys', 'Pune', 'System Engineer', 5.50),
(3, 'Wipro', 'Mumbai', 'Software Engineer', 5.00),
(4, 'Accenture', 'Pune', 'Developer', 6.00),
(5, 'Cognizant', 'Mumbai', 'Programmer Analyst', 5.50);


-- MESS
CREATE TABLE mess (
    id INT PRIMARY KEY,
    student_id INT,
    date DATE,
    breakfast VARCHAR(50),
    lunch VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES students(id)
);

INSERT INTO mess (id, student_id, date, breakfast, lunch) VALUES
(1, 1, '2026-08-01', 'Poha', 'Dal Rice'),
(2, 2, '2026-08-01', 'Upma', 'Chapati Bhaji'),
(3, 3, '2026-08-01', 'Idli', 'Dal Rice'),
(4, 4, '2026-08-01', 'Poha', 'Paneer Rice'),
(5, 5, '2026-08-01', 'Upma', 'Chapati Bhaji');



SELECT * FROM students;
SELECT * FROM admissions;
SELECT * FROM university;
SELECT * FROM tpo;
SELECT * FROM companies;
SELECT * FROM mess;




SELECT name, course
FROM students;

SELECT *
FROM students;

-- DISTINCT
SELECT DISTINCT course
FROM students;

-- WHERE
SELECT name, course
FROM students
WHERE course = 'BTech CSE';

-- AND OPERATION
SELECT *
FROM students
WHERE course = 'BTech CSE'
AND name LIKE 'A%';


-- OR OPERATOR
SELECT *
FROM students
WHERE course = 'BTech CSE'
OR course = 'BTech IT';

-- NOT OPERATOR
SELECT *
FROM students
WHERE NOT course = 'BTech CSE';

-- parenthesis
SELECT *
FROM students
WHERE (course = 'BTech CSE' OR course = 'BTech IT');

 
SELECT * FROM Students WHERE name LIKE'A%'; 
SELECT * FROM Students WHERE name LIKE'%a';  
SELECT * FROM Students WHERE name LIKE'%a%'; 


  
