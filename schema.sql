-- schema.sql
-- DDL Script: Defines the structure (schema) of the LMS database in MySQL.

-- Create the database
CREATE DATABASE IF NOT EXISTS lmms_project;

-- Select the database for subsequent commands
USE lms_project;


-- 1. Students Table
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    enrollment_date DATE DEFAULT (CURDATE())
);

-- 2. Instructors Table
CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL
);

-- 3. Courses Table
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    credits DECIMAL(2, 1) NOT NULL, 
    instructor_id INT NOT NULL,
    
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id) 
        REFERENCES Instructors (instructor_id)
        ON DELETE RESTRICT -- Prevents deleting an instructor if they are assigned to a course
);

-- 4. Modules Table (Lessons)
CREATE TABLE Modules (
    module_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    module_name VARCHAR(255) NOT NULL,
    sequence_number INT NOT NULL,
    content_type VARCHAR(50) NOT NULL,
    
    CONSTRAINT fk_module_course
        FOREIGN KEY (course_id) 
        REFERENCES Courses (course_id)
        ON DELETE CASCADE, -- Deleting a course deletes its modules
    
    CONSTRAINT check_content_type
        CHECK (content_type IN ('Video', 'Quiz', 'Reading', 'Assignment')),
        
    -- Ensures modules in a single course have a unique sequence number
    UNIQUE (course_id, sequence_number) 
);

-- 5. Enrollments Table (Junction for M:N Students-Courses)
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE()),
    completion_date DATE NULL,
    
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) 
        REFERENCES Students (student_id)
        ON DELETE CASCADE, 
        
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) 
        REFERENCES Courses (course_id)
        ON DELETE CASCADE,
        
    -- A student can only enroll in the same course once
    CONSTRAINT unique_enrollment
        UNIQUE (student_id, course_id)
);

-- 6. Grades Table
CREATE TABLE Grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    module_id INT NOT NULL,
    score DECIMAL(5, 2) NOT NULL, 
    date_graded DATE DEFAULT (CURRENT_DATE()),
    
    CONSTRAINT fk_grade_student
        FOREIGN KEY (student_id) 
        REFERENCES Students (student_id)
        ON DELETE CASCADE, 
        
    CONSTRAINT fk_grade_module
        FOREIGN KEY (module_id) 
        REFERENCES Modules (module_id)
        ON DELETE CASCADE,
        
    -- A student should only have one grade per module
    CONSTRAINT unique_grade_per_module
        UNIQUE (student_id, module_id),
        
    CONSTRAINT check_score_range
        CHECK (score >= 0 AND score <= 100)
);

-- 7. Attendance Table
CREATE TABLE Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    module_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    
    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id) 
        REFERENCES Students (student_id)
        ON DELETE CASCADE, 
        
    CONSTRAINT fk_attendance_module
        FOREIGN KEY (module_id) 
        REFERENCES Modules (module_id)
        ON DELETE CASCADE,
        
    CONSTRAINT check_attendance_status
        CHECK (status IN ('Present', 'Absent', 'Completed', 'Viewed')),
        
    -- Ensures a unique record for a student on a specific module on a specific date
    CONSTRAINT unique_attendance_record
        UNIQUE (student_id, module_id, attendance_date)
);


-- ----------------------------------------------------
-- Indexing Foreign Keys for Join Performance (Standard Practice)
-- ----------------------------------------------------

CREATE INDEX idx_courses_instructor_id ON Courses (instructor_id);
CREATE INDEX idx_modules_course_id ON Modules (course_id);
CREATE INDEX idx_enrollments_student_id ON Enrollments (student_id);
CREATE INDEX idx_enrollments_course_id ON Enrollments (course_id);
CREATE INDEX idx_grades_student_id ON Grades (student_id);
CREATE INDEX idx_grades_module_id ON Grades (module_id);
CREATE INDEX idx_attendance_student_id ON Attendance (student_id);
CREATE INDEX idx_attendance_module_id ON Attendance (module_id);

-- Optimization: Add an index on Students name fields for efficient lookup (used in Q1)
CREATE INDEX idx_students_name ON Students (first_name, last_name);