-- populate_data.sql
-- Safe version: Use INSERT IGNORE to avoid duplicates

USE lms_project;

-- ----------------------------------------------------
-- 1. Instructors (10 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Instructors (first_name, last_name, email, hire_date) VALUES
('Alan', 'Turing', 'alan.turing@lms.edu', '2010-08-15'),
('Ada', 'Lovelace', 'ada.lovelace@lms.edu', '2012-05-20'),
('Grace', 'Hopper', 'grace.hopper@lms.edu', '2014-11-01'),
('Linus', 'Torvalds', 'linus.torvalds@lms.edu', '2016-01-10'),
('Barbara', 'Liskov', 'barbara.liskov@lms.edu', '2011-03-25'),
('Donald', 'Knuth', 'donald.knuth@lms.edu', '2009-07-07'),
('Vint', 'Cerf', 'vint.cerf@lms.edu', '2018-09-12'),
('Shafi', 'Goldwasser', 'shafi.goldwasser@lms.edu', '2019-04-30'),
('Geoffrey', 'Hinton', 'geoffrey.hinton@lms.edu', '2017-10-05'),
('Frances', 'Allen', 'frances.allen@lms.edu', '2008-01-18');

-- ----------------------------------------------------
-- 2. Courses (15 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Courses (course_name, description, credits, instructor_id) VALUES
('Introduction to Python', 'Fundamentals of programming with Python.', 3.0, 1),
('Advanced SQL & DB Design', 'In-depth SQL, normalization, and performance.', 4.0, 6),
('Data Structures & Algorithms', 'Core algorithms and data structures for engineers.', 4.0, 5),
('Web Development 101', 'HTML, CSS, and basic JavaScript.', 3.0, 2),
('Machine Learning Fundamentals', 'Basic concepts of ML and neural networks.', 4.0, 9),
('Database Optimization', 'Indexing, query plans, and performance tuning.', 3.0, 6),
('Network Security', 'Cryptography and secure communication.', 3.0, 7),
('Operating Systems', 'Kernel design and system programming.', 4.0, 4),
('Project Management', 'Agile methodologies and team coordination.', 2.0, 3),
('Calculus for Engineers', 'Applied calculus for STEM fields.', 4.0, 1),
('Discrete Mathematics', 'Logic, sets, and number theory.', 3.0, 5),
('Frontend Frameworks (React)', 'Building modern UIs with React.', 3.0, 2),
('Software Testing & QA', 'Unit, integration, and end-to-end testing.', 2.0, 3),
('Cloud Computing Basics', 'Introduction to AWS and Azure services.', 3.0, 8),
('Advanced Cryptography', 'Zero-knowledge proofs and blockchain tech.', 4.0, 8);

-- ----------------------------------------------------
-- 3. Students (55 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Students (first_name, last_name, email, enrollment_date) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '2023-09-01'), 
('Bob', 'Johnson', 'bob.johnson@example.com', '2023-09-01'),
('Charlie', 'Brown', 'charlie.brown@example.com', '2023-09-01'),
('Diana', 'Prince', 'diana.prince@example.com', '2023-09-01'),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '2023-09-01');

INSERT IGNORE INTO Students (first_name, last_name, email, enrollment_date)
SELECT 
    CONCAT('Student', seq.seq_num),
    CONCAT('User', seq.seq_num),
    CONCAT('student', seq.seq_num, '@example.com'),
    DATE_SUB(CURDATE(), INTERVAL (55 - seq.seq_num) DAY)
FROM (
    SELECT @row := @row + 1 AS seq_num
    FROM (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
          UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t1,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
          UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t2,
         (SELECT @row := 0) r
    LIMIT 50
) AS seq;

-- ----------------------------------------------------
-- 4. Modules (60 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Modules (course_id, module_name, sequence_number, content_type) VALUES
(1, 'Python Setup & Syntax', 1, 'Video'), (1, 'Data Types & Variables Quiz', 2, 'Quiz'), (1, 'Control Flow', 3, 'Video'), (1, 'Final Python Assignment', 4, 'Assignment'),
(2, 'Normalization Review', 1, 'Reading'), (2, 'Stored Procedures', 2, 'Video'), (2, 'Views and Triggers', 3, 'Video'), (2, 'SQL Optimization Quiz', 4, 'Quiz'),
(3, 'Big O Notation', 1, 'Video'), (3, 'Searching Algorithms', 2, 'Assignment'), (3, 'Sorting Algorithms', 3, 'Video'), (3, 'Graph Theory Basics', 4, 'Reading'),
(4, 'HTML Structure', 1, 'Video'), (4, 'CSS Styling', 2, 'Quiz'), (4, 'Intro to JavaScript', 3, 'Video'), (4, 'DOM Manipulation', 4, 'Assignment'),
(5, 'Linear Regression', 1, 'Video'), (5, 'Model Training Quiz', 2, 'Quiz'), (5, 'Clustering', 3, 'Video'), (5, 'Final ML Project', 4, 'Assignment'),
(6, 'Indexing Strategies', 1, 'Reading'), (6, 'EXPLAIN PLAN analysis', 2, 'Video'), (6, 'Connection Pooling', 3, 'Reading'), (6, 'Optimization Techniques Quiz', 4, 'Quiz'),
(7, 'Hashing and Salting', 1, 'Video'), (7, 'Public Key Infrastructure', 2, 'Reading'), (7, 'VPN Setup', 3, 'Assignment'), (7, 'Firewall Configuration', 4, 'Quiz'),
(8, 'Kernel vs User Mode', 1, 'Reading'), (8, 'Process Scheduling', 2, 'Video'), (8, 'Memory Management', 3, 'Assignment'), (8, 'Filesystems Quiz', 4, 'Quiz'),
(9, 'Agile vs Waterfall', 1, 'Video'), (9, 'SCRUM Roles', 2, 'Reading'), (9, 'Burndown Charts', 3, 'Video'), (9, 'Sprint Retrospective', 4, 'Assignment'),
(10, 'Limits and Continuity', 1, 'Video'), (10, 'Derivatives', 2, 'Quiz'), (10, 'Integration Basics', 3, 'Assignment'), (10, 'Applied Integrals', 4, 'Video'),
(11, 'Set Theory', 1, 'Video'), (11, 'Proof Techniques', 2, 'Reading'), (11, 'Boolean Logic Quiz', 3, 'Quiz'), (11, 'Number Theory', 4, 'Assignment'),
(12, 'Components and Props', 1, 'Video'), (12, 'State and Hooks', 2, 'Assignment'), (12, 'Routing', 3, 'Video'), (12, 'Testing React Apps', 4, 'Quiz'),
(13, 'Unit Testing (Jest)', 1, 'Video'), (13, 'Integration Testing', 2, 'Reading'), (13, 'Test Coverage', 3, 'Assignment'), (13, 'Mocking and Spies Quiz', 4, 'Quiz'),
(14, 'IaaS vs PaaS vs SaaS', 1, 'Video'), (14, 'Virtual Machines', 2, 'Quiz'), (14, 'Serverless Functions', 3, 'Video'), (14, 'Cloud Architecture', 4, 'Reading'),
(15, 'Elliptic Curve Cryptography', 1, 'Reading'), (15, 'Homomorphic Encryption', 2, 'Video'), (15, 'Blockchain Fundamentals', 3, 'Video'), (15, 'ZK Proofs', 4, 'Assignment');

-- ----------------------------------------------------
-- 5. Enrollments (150 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Enrollments (student_id, course_id, enrollment_date, completion_date)
SELECT s.student_id, c.course_id, DATE_SUB(CURRENT_DATE(), INTERVAL (s.student_id + c.course_id) DAY),
       CASE WHEN s.student_id <= 5 AND c.course_id <= 10 
            THEN DATE_ADD(DATE_SUB(CURRENT_DATE(), INTERVAL (s.student_id + c.course_id) DAY), INTERVAL 60 DAY) 
            ELSE NULL 
       END
FROM Students s
JOIN Courses c
WHERE s.student_id BETWEEN 1 AND 10
  AND c.course_id BETWEEN 1 AND 15;

-- ----------------------------------------------------
-- 6. Grades (60 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Grades (student_id, module_id, score, date_graded)
SELECT s.student_id, m.module_id, FLOOR(RAND() * (100 - 65 + 1) + 65),
       DATE_SUB(CURRENT_DATE(), INTERVAL (s.student_id * 5 + m.module_id) DAY)
FROM Students s
JOIN Modules m ON m.course_id IN (1,2,3)
WHERE s.student_id BETWEEN 1 AND 5
  AND m.content_type IN ('Quiz','Assignment');

-- ----------------------------------------------------
-- 7. Attendance (20 records)
-- ----------------------------------------------------
INSERT IGNORE INTO Attendance (student_id, module_id, attendance_date, status)
SELECT s.student_id, m.module_id, DATE_SUB(CURRENT_DATE(), INTERVAL (s.student_id * 2) DAY),
       CASE WHEN m.content_type='Video' THEN 'Viewed' ELSE 'Completed' END
FROM Students s
JOIN Modules m ON m.course_id = 1
WHERE s.student_id BETWEEN 1 AND 5;
