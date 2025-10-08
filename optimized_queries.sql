CREATE INDEX idx_grades_student_id_grade_id ON Grades (student_id, grade_id);
CREATE INDEX idx_enrollments_course_completion ON Enrollments (course_id, completion_date);
CREATE INDEX idx_modules_course_seq ON Modules (course_id, sequence_number);