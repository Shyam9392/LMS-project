-- reporting_queries.sql
-- Contains all Standard Queries and Advanced Analytical Reports for the LMS Database.

-- ***************************************************
-- Standard Queries (Q1, Q2)
-- ***************************************************

-- Q1: Find all courses a specific student (Alice Smith) is enrolled in.
SELECT
    C.course_name,
    E.enrollment_date,
    E.completion_date
FROM
    Enrollments E
JOIN
    Courses C ON E.course_id = C.course_id
JOIN
    Students S ON E.student_id = S.student_id
WHERE
    S.first_name = 'Alice' AND S.last_name = 'Smith';

-- Q2: Get a student's grade for a specific module (Student 1, Module 2: 'Data Types & Variables Quiz').
SELECT
    S.first_name,
    S.last_name,
    M.module_name,
    G.score,
    G.date_graded
FROM
    Grades G
JOIN
    Students S ON G.student_id = S.student_id
JOIN
    Modules M ON G.module_id = M.module_id
WHERE
    S.student_id = 1 AND M.module_name = 'Data Types & Variables Quiz';


-- ***************************************************
-- Advanced Analytical Reports (R1 - R6)
-- ***************************************************

-- R1: Top 5 Most Active Students (Ranked by number of graded modules/assignments completed)
SELECT
    S.student_id,
    S.first_name,
    S.last_name,
    COUNT(G.grade_id) AS total_graded_modules
FROM
    Students S
JOIN
    Grades G ON S.student_id = G.student_id
GROUP BY
    S.student_id, S.first_name, S.last_name
ORDER BY
    total_graded_modules DESC
LIMIT 5;

-- R2: Course Completion Rate (Percentage of enrollments completed for each course)
SELECT
    C.course_name,
    COUNT(E.enrollment_id) AS total_enrollments,
    SUM(CASE WHEN E.completion_date IS NOT NULL THEN 1 ELSE 0 END) AS completed_enrollments,
    (SUM(CASE WHEN E.completion_date IS NOT NULL THEN 1 ELSE 0 END) / COUNT(E.enrollment_id)) * 100 AS completion_rate_pct
FROM
    Courses C
JOIN
    Enrollments E ON C.course_id = E.course_id
GROUP BY
    C.course_name
ORDER BY
    completion_rate_pct DESC;

-- R3: Instructor Performance (Average score achieved by students in each instructor's courses)
SELECT
    I.first_name AS instructor_first_name,
    I.last_name AS instructor_last_name,
    COUNT(DISTINCT C.course_id) AS total_courses_taught,
    ROUND(AVG(G.score), 2) AS average_student_score 
FROM
    Instructors I
JOIN
    Courses C ON I.instructor_id = C.instructor_id
JOIN
    Modules M ON C.course_id = M.course_id
JOIN
    Grades G ON M.module_id = G.module_id
GROUP BY
    I.instructor_id, I.first_name, I.last_name
ORDER BY
    average_student_score DESC;

-- R4: Underperforming Modules (Lowest Average Score)
-- Identifies modules where students struggled the most based on lowest average grade.
SELECT
    C.course_name,
    M.module_name,
    ROUND(AVG(G.score), 2) AS average_score
FROM
    Grades G
JOIN
    Modules M ON G.module_id = M.module_id
JOIN
    Courses C ON M.course_id = C.course_id
GROUP BY
    C.course_id, C.course_name, M.module_id, M.module_name
ORDER BY
    average_score ASC
LIMIT 5;

-- R5: Busiest Instructors (Total Active Enrollments)
-- Finds instructors with the highest number of students currently enrolled (completion_date IS NULL).
SELECT
    I.first_name,
    I.last_name,
    COUNT(E.enrollment_id) AS total_active_enrollments
FROM
    Instructors I
JOIN
    Courses C ON I.instructor_id = C.instructor_id
JOIN
    Enrollments E ON C.course_id = E.course_id
WHERE
    E.completion_date IS NULL 
GROUP BY
    I.instructor_id, I.first_name, I.last_name
ORDER BY
    total_active_enrollments DESC
LIMIT 5;

-- R6: Student Enrollment Diversification (Single vs. Multiple Courses)
-- Analyzes the student body to see how many are taking multiple courses.
WITH StudentEnrollmentCounts AS (
    -- Count the number of enrollments for each student
    SELECT
        student_id,
        COUNT(course_id) AS num_courses
    FROM
        Enrollments
    GROUP BY
        student_id
)
SELECT
    COUNT(student_id) AS total_students_with_enrollments,
    SUM(CASE WHEN num_courses = 1 THEN 1 ELSE 0 END) AS students_in_one_course,
    SUM(CASE WHEN num_courses > 1 THEN 1 ELSE 0 END) AS students_in_multiple_courses,
    -- Calculate percentage of students taking multiple courses
    ROUND((SUM(CASE WHEN num_courses > 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(student_id)), 2) AS pct_multiple_enrollments
FROM
    StudentEnrollmentCounts;