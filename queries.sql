-- SQL practice queries and reports
USE student_management;

-- 1. Display all students
SELECT * FROM students;

-- 2. Display all available courses
SELECT * FROM courses;

-- 3. Show students with their enrolled courses and marks
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.marks
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY student_name, c.course_name;

-- 4. Find students who scored 80 or more
SELECT
    s.first_name,
    s.last_name,
    c.course_name,
    e.marks
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE e.marks >= 80
ORDER BY e.marks DESC;

-- 5. Calculate average marks for each course
SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY average_marks DESC;

-- 6. Count students enrolled in each course
SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;

-- 7. Find students who are not enrolled in any course
SELECT
    s.student_id,
    s.first_name,
    s.last_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 8. Find students whose marks are above the overall average
SELECT DISTINCT
    s.student_id,
    s.first_name,
    s.last_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- 9. Show courses with an average mark greater than or equal to 80
SELECT
    c.course_name,
    ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.marks) >= 80;

-- 10. Update a student's phone number (example)
-- UPDATE students SET phone = '9999900001' WHERE student_id = 1;

-- 11. Delete an enrollment (example; uncomment to run)
-- DELETE FROM enrollments WHERE enrollment_id = 1;
