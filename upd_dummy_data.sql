USE upd_campussphere;

-- =========================================================
-- COMPLETE SEMESTER 2 DEMO DATA
-- Run only on a fresh database after schema.sql
-- =========================================================

-- ---------------- DEPARTMENTS ----------------

INSERT INTO departments (department_code, department_name)
VALUES
('CE', 'Computer Engineering'),
('CSE', 'Computer Science Engineering'),
('AIML', 'Artificial Intelligence and Machine Learning'),
('IT', 'Information Technology');

-- ---------------- USERS ----------------
-- Admin: admin / admin123
-- Faculty: faculty1 to faculty10 / faculty123
-- Student: student1 to student20 / student123

INSERT INTO users (username, password, role)
VALUES
('admin', 'admin123', 'ADMIN'),

('faculty1', 'faculty123', 'FACULTY'),
('faculty2', 'faculty123', 'FACULTY'),
('faculty3', 'faculty123', 'FACULTY'),
('faculty4', 'faculty123', 'FACULTY'),
('faculty5', 'faculty123', 'FACULTY'),
('faculty6', 'faculty123', 'FACULTY'),
('faculty7', 'faculty123', 'FACULTY'),
('faculty8', 'faculty123', 'FACULTY'),
('faculty9', 'faculty123', 'FACULTY'),
('faculty10', 'faculty123', 'FACULTY'),

('student1', 'student123', 'STUDENT'),
('student2', 'student123', 'STUDENT'),
('student3', 'student123', 'STUDENT'),
('student4', 'student123', 'STUDENT'),
('student5', 'student123', 'STUDENT'),
('student6', 'student123', 'STUDENT'),
('student7', 'student123', 'STUDENT'),
('student8', 'student123', 'STUDENT'),
('student9', 'student123', 'STUDENT'),
('student10', 'student123', 'STUDENT'),
('student11', 'student123', 'STUDENT'),
('student12', 'student123', 'STUDENT'),
('student13', 'student123', 'STUDENT'),
('student14', 'student123', 'STUDENT'),
('student15', 'student123', 'STUDENT'),
('student16', 'student123', 'STUDENT'),
('student17', 'student123', 'STUDENT'),
('student18', 'student123', 'STUDENT'),
('student19', 'student123', 'STUDENT'),
('student20', 'student123', 'STUDENT');

-- ---------------- FACULTY ----------------
-- Faculty IDs will become 1 to 10.

INSERT INTO faculty (
    user_id, faculty_code, name, email, phone,
    qualification, department_id
)
VALUES
(2, 'FAC001', 'Dr. Anil Kumar',
 'anil@campussphere.edu', '9000000001', 'M.Tech', 1),

(3, 'FAC002', 'Prof. Neha Shah',
 'neha@campussphere.edu', '9000000002', 'M.Tech', 1),

(4, 'FAC003', 'Dr. Priya Sharma',
 'priya@campussphere.edu', '9000000003', 'PhD', 2),

(5, 'FAC004', 'Prof. Rahul Mehta',
 'rahul@campussphere.edu', '9000000004', 'M.Tech', 2),

(6, 'FAC005', 'Dr. Kavita Rao',
 'kavita@campussphere.edu', '9000000005', 'PhD', 3),

(7, 'FAC006', 'Prof. Amit Joshi',
 'amit@campussphere.edu', '9000000006', 'M.Tech', 3),

(8, 'FAC007', 'Dr. Sneha Patel',
 'sneha@campussphere.edu', '9000000007', 'PhD', 4),

(9, 'FAC008', 'Prof. Vivek Singh',
 'vivek@campussphere.edu', '9000000008', 'M.Tech', 4),

(10, 'FAC009', 'Dr. Rakesh Jain',
 'rakesh@campussphere.edu', '9000000009', 'PhD', 2),

(11, 'FAC010', 'Prof. Pooja Verma',
 'pooja@campussphere.edu', '9000000010', 'M.Tech', 1);

-- ---------------- STUDENTS ----------------
-- Student IDs will become 1 to 20.

INSERT INTO students (
    user_id, enrollment_number, name, email, phone,
    date_of_birth, gender, department_id, current_semester
)
VALUES
(12, '101', 'Aarav Khan',
 'aarav@student.edu', '9800000001',
 '2007-01-10', 'MALE', 1, 2),

(13, '102', 'Sara Patel',
 'sara@student.edu', '9800000002',
 '2007-02-15', 'FEMALE', 1, 2),

(14, '103', 'Rohan Verma',
 'rohan@student.edu', '9800000003',
 '2007-03-20', 'MALE', 1, 2),

(15, '104', 'Meera Iyer',
 'meera@student.edu', '9800000004',
 '2007-04-12', 'FEMALE', 1, 2),

(16, '105', 'Aditya Rao',
 'aditya@student.edu', '9800000005',
 '2007-05-25', 'MALE', 1, 2),

(17, 'CSE2026001', 'Ishita Sharma',
 'ishita@student.edu', '9800000006',
 '2007-01-18', 'FEMALE', 2, 2),

(18, 'CSE2026002', 'Kabir Singh',
 'kabir@student.edu', '9800000007',
 '2007-02-09', 'MALE', 2, 2),

(19, 'CSE2026003', 'Ananya Gupta',
 'ananya@student.edu', '9800000008',
 '2007-03-11', 'FEMALE', 2, 2),

(20, 'CSE2026004', 'Arjun Nair',
 'arjun@student.edu', '9800000009',
 '2007-04-14', 'MALE', 2, 2),

(21, 'CSE2026005', 'Diya Kulkarni',
 'diya@student.edu', '9800000010',
 '2007-05-17', 'FEMALE', 2, 2),

(22, 'AIML2026001', 'Yash Desai',
 'yash@student.edu', '9800000011',
 '2007-06-20', 'MALE', 3, 2),

(23, 'AIML2026002', 'Riya Kapoor',
 'riya@student.edu', '9800000012',
 '2007-07-22', 'FEMALE', 3, 2),

(24, 'AIML2026003', 'Dev Malhotra',
 'dev@student.edu', '9800000013',
 '2007-08-05', 'MALE', 3, 2),

(25, 'AIML2026004', 'Nisha Agarwal',
 'nisha@student.edu', '9800000014',
 '2007-09-08', 'FEMALE', 3, 2),

(26, 'AIML2026005', 'Kunal Shah',
 'kunal@student.edu', '9800000015',
 '2007-10-15', 'MALE', 3, 2),

(27, '106', 'Tanvi Mehta',
 'tanvi@student.edu', '9800000016',
 '2007-01-07', 'FEMALE', 4, 2),

(28, '107', 'Harsh Patel',
 'harsh@student.edu', '9800000017',
 '2007-02-13', 'MALE', 4, 2),

(29, '108', 'Simran Kaur',
 'simran@student.edu', '9800000018',
 '2007-03-19', 'FEMALE', 4, 2),

(30, '109', 'Manav Joshi',
 'manav@student.edu', '9800000019',
 '2007-04-23', 'MALE', 4, 2),

(31, '110', 'Aditi Mishra',
 'aditi@student.edu', '9800000020',
 '2007-05-29', 'FEMALE', 4, 2);

-- ---------------- SEMESTER 2 COURSES ----------------

INSERT INTO courses (department_id, course_code, course_name, credits)
VALUES
(1, 'DSJ201', 'Data Structures using Java', 4),
(1, 'DBMS201', 'Database Management System', 4),
(2, 'MTH201', 'Mathematics II', 4),
(3, 'FEEE201', 'Fundamentals of Electronics', 3),
(4, 'OOPJ201', 'Object Oriented Programming using Java', 4);

-- ---------------- FACULTY COURSE ASSIGNMENTS ----------------

INSERT INTO course_assignments (
    course_id, faculty_id, academic_year
)
VALUES
(1, 1, '2026-27'),
(1, 2, '2026-27'),

(2, 3, '2026-27'),
(2, 4, '2026-27'),

(3, 5, '2026-27'),
(3, 6, '2026-27'),

(4, 7, '2026-27'),
(4, 8, '2026-27'),

(5, 9, '2026-27'),
(5, 10, '2026-27');

-- ---------------- COURSE SCHEDULE ----------------

INSERT INTO course_schedule (
    course_id, day_of_week, start_time, end_time
)
VALUES
(1, 'MONDAY', '09:00:00', '10:00:00'),
(2, 'TUESDAY', '10:00:00', '11:00:00'),
(3, 'WEDNESDAY', '11:00:00', '12:00:00'),
(4, 'THURSDAY', '09:00:00', '10:00:00'),
(5, 'FRIDAY', '10:00:00', '11:00:00');

-- ---------------- STUDENT SUBJECT ALLOCATION ----------------
-- Every student receives all Semester 2 subjects.

INSERT INTO enrollments (
    student_id, course_id, enrollment_date
)
SELECT
    s.student_id,
    c.course_id,
    CURDATE()
FROM students s
CROSS JOIN courses c;

-- ---------------- ATTENDANCE ----------------
-- Students 3, 10 and 18 have low attendance for report demonstration.

INSERT INTO attendance (
    student_id, course_id, attendance_date, status, marked_by
)
SELECT
    s.student_id,
    c.course_id,
    DATE_SUB(CURDATE(), INTERVAL 7 DAY),

    CASE
        WHEN s.student_id IN (3, 10, 18) THEN 'ABSENT'
        ELSE 'PRESENT'
    END,

    CASE c.course_id
        WHEN 1 THEN 1
        WHEN 2 THEN 3
        WHEN 3 THEN 5
        WHEN 4 THEN 7
        WHEN 5 THEN 9
    END
FROM students s
CROSS JOIN courses c;

INSERT INTO attendance (
    student_id, course_id, attendance_date, status, marked_by
)
SELECT
    s.student_id,
    c.course_id,
    DATE_SUB(CURDATE(), INTERVAL 6 DAY),

    CASE
        WHEN s.student_id IN (3, 10, 18) THEN 'ABSENT'
        WHEN MOD(s.student_id, 6) = 0 THEN 'ABSENT'
        ELSE 'PRESENT'
    END,

    CASE c.course_id
        WHEN 1 THEN 1
        WHEN 2 THEN 3
        WHEN 3 THEN 5
        WHEN 4 THEN 7
        WHEN 5 THEN 9
    END
FROM students s
CROSS JOIN courses c;

-- ---------------- EXAMS ----------------
-- DBMS T1 is open for faculty marks-entry demonstration.

INSERT INTO exams (
    course_id, exam_type, exam_date,
    total_marks, is_marks_entry_open
)
VALUES
(1, 'T1', DATE_SUB(CURDATE(), INTERVAL 5 DAY), 20, FALSE),
(2, 'T1', CURDATE(), 20, TRUE),
(3, 'T1', DATE_SUB(CURDATE(), INTERVAL 4 DAY), 20, FALSE),
(4, 'T1', DATE_SUB(CURDATE(), INTERVAL 3 DAY), 20, FALSE),
(5, 'T1', DATE_SUB(CURDATE(), INTERVAL 2 DAY), 20, FALSE);

-- Closed-exam results.
-- DBMS T1 remains empty so Faculty 3 or Faculty 4 can enter marks.

INSERT INTO results (
    exam_id, student_id, marks_obtained, grade, grade_point
)
SELECT
    e.exam_id,
    s.student_id,

    CASE MOD(s.student_id, 5)
        WHEN 0 THEN 18.00
        WHEN 1 THEN 16.00
        WHEN 2 THEN 14.00
        WHEN 3 THEN 12.00
        ELSE 8.00
    END,

    CASE MOD(s.student_id, 5)
        WHEN 0 THEN 'O'
        WHEN 1 THEN 'A+'
        WHEN 2 THEN 'A'
        WHEN 3 THEN 'B+'
        ELSE 'C'
    END,

    CASE MOD(s.student_id, 5)
        WHEN 0 THEN 10.0
        WHEN 1 THEN 9.0
        WHEN 2 THEN 8.0
        WHEN 3 THEN 7.0
        ELSE 5.0
    END
FROM exams e
CROSS JOIN students s
WHERE e.exam_id IN (1, 3, 4, 5);

-- ---------------- FEE STRUCTURES ----------------

INSERT INTO fee_structures (fee_type, amount, is_active)
VALUES
('TUITION', 50000.00, TRUE),
('EXAM', 2000.00, TRUE),
('LIBRARY', 1000.00, TRUE);

-- ---------------- STUDENT FEES INITIALIZATION ----------------
-- Initially every student is UNPAID.

UPDATE students
SET fee_total_amount = 53000.00,
    fee_amount_paid = 0.00,
    fee_status = 'UNPAID',
    fee_due_date = DATE_ADD(CURDATE(), INTERVAL 30 DAY);

-- ---------------- FEE PAYMENTS ----------------
-- The trigger automatically changes Students 1 to 5 from UNPAID to PAID.

INSERT INTO fee_payments (
    student_id,
    amount,
    payment_date,
    payment_method
)
VALUES
(1, 53000.00, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'ONLINE'),
(2, 53000.00, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'ONLINE'),
(3, 53000.00, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'ONLINE'),
(4, 53000.00, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'ONLINE'),
(5, 53000.00, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'ONLINE');

-- ---------------- NOTICES ----------------

INSERT INTO notices (
    title, content, posted_by, target_audience,
    target_department_id, target_semester, posted_date
)
VALUES
(
    'Welcome to Semester 2',
    'Welcome to CampusSphere. Please check attendance, exam marks and fee status regularly.',
    1,
    'ALL',
    NULL,
    NULL,
    CURDATE()
),

(
    'CSE Examination Notice',
    'The DBMS T1 marks-entry window is currently open for faculty.',
    1,
    'DEPARTMENT',
    2,
    NULL,
    CURDATE()
),

(
    'Semester 2 Fee Notice',
    'Students with unpaid fees must complete full payment before the due date.',
    1,
    'SEMESTER',
    NULL,
    2,
    CURDATE()
);
