-- Create the database for the student records system
CREATE DATABASE student_records;
USE student_records;

--
-- Table structure for `Students`
--
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    enrollment_date DATE
);

--
-- Table structure for `Courses`
--
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    course_credits INT NOT NULL
);

--
-- Table structure for `Enrollments`
-- This table establishes a Many-to-Many relationship between Students and Courses
--
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    grade DECIMAL(5, 2),
    enrollment_date DATE,
    -- Composite primary key on student_id and course_id to prevent duplicate enrollments
    UNIQUE KEY unique_enrollment (student_id, course_id),
    -- Foreign key constraints
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

--
-- Example data (optional, but good for testing)
--
INSERT INTO Students (first_name, last_name, email, enrollment_date) VALUES
('John', 'Doe', 'john.doe@email.com', '2023-09-01'),
('Jane', 'Smith', 'jane.smith@email.com', '2023-09-01');

INSERT INTO Courses (course_name, course_credits) VALUES
('Database Design', 4),
('Introduction to Programming', 3);

INSERT INTO Enrollments (student_id, course_id, grade, enrollment_date) VALUES
(1, 1, 95.50, '2023-09-01'),
(1, 2, 88.00, '2023-09-05'),
(2, 1, 92.75, '2023-09-02');