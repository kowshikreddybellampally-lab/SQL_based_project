-- Sample records for Student Management System
USE student_management;

INSERT INTO students (first_name, last_name, email, phone, admission_date) VALUES
('Aarav', 'Sharma', 'aarav.sharma@example.com', '9876500001', '2025-06-10'),
('Diya', 'Reddy', 'diya.reddy@example.com', '9876500002', '2025-06-12'),
('Ishaan', 'Kumar', 'ishaan.kumar@example.com', '9876500003', '2025-06-15'),
('Meera', 'Patel', 'meera.patel@example.com', '9876500004', '2025-06-18'),
('Rahul', 'Verma', 'rahul.verma@example.com', '9876500005', '2025-06-20');

INSERT INTO courses (course_name, department, credits) VALUES
('Database Management Systems', 'Computer Science', 4),
('Java Programming', 'Computer Science', 3),
('Web Development', 'Information Technology', 3),
('Data Analytics', 'Information Technology', 4);

INSERT INTO enrollments (student_id, course_id, enrollment_date, marks) VALUES
(1, 1, '2025-07-01', 88.50),
(1, 2, '2025-07-01', 79.00),
(2, 1, '2025-07-02', 92.00),
(2, 3, '2025-07-02', 85.50),
(3, 2, '2025-07-03', 73.00),
(3, 4, '2025-07-03', 81.00),
(4, 1, '2025-07-04', 67.50),
(4, 3, '2025-07-04', 90.00);
