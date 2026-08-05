CREATE DATABASE IF NOT EXISTS upd_campussphere;
USE upd_campussphere;

CREATE TABLE users (
    user_id       INT           AUTO_INCREMENT,
    username      VARCHAR(50)   NOT NULL,
    password      VARCHAR(100)  NOT NULL,
    role          ENUM('ADMIN', 'FACULTY', 'STUDENT') NOT NULL,
    is_active     BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (user_id),
    UNIQUE KEY uk_users_username (username)
);

CREATE TABLE departments (
    department_id    INT           AUTO_INCREMENT,
    department_code  VARCHAR(10)   NOT NULL,
    department_name  VARCHAR(100)  NOT NULL,
    is_active        BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (department_id),
    UNIQUE KEY uk_departments_code (department_code),
    UNIQUE KEY uk_departments_name (department_name)
);

CREATE TABLE students (
    student_id         INT           AUTO_INCREMENT,
    user_id            INT           NOT NULL,
    enrollment_number  VARCHAR(20)   NOT NULL,
    name               VARCHAR(100)  NOT NULL,
    email              VARCHAR(100)  NULL,
    phone              VARCHAR(15)   NULL,
    date_of_birth      DATE          NULL,
    gender             ENUM('MALE', 'FEMALE', 'OTHER') NULL,
    department_id      INT           NOT NULL,
    current_semester   INT           NOT NULL DEFAULT 2,
    is_active          BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at         DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (student_id),
    UNIQUE KEY uk_students_user_id (user_id),
    UNIQUE KEY uk_students_enrollment (enrollment_number),
    UNIQUE KEY uk_students_email (email),

    CONSTRAINT fk_students_user
        FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),

    CONSTRAINT chk_students_semester
        CHECK (current_semester = 2)

);

CREATE TABLE faculty (
    faculty_id     INT           AUTO_INCREMENT,
    user_id        INT           NOT NULL,
    faculty_code   VARCHAR(20)   NOT NULL,
    name           VARCHAR(100)  NOT NULL,
    email          VARCHAR(100)  NULL,
    phone          VARCHAR(15)   NULL,
    qualification  VARCHAR(100)  NULL,
    department_id  INT           NOT NULL,
    is_active      BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (faculty_id),
    UNIQUE KEY uk_faculty_user_id (user_id),
    UNIQUE KEY uk_faculty_code (faculty_code),
    UNIQUE KEY uk_faculty_email (email),

    CONSTRAINT fk_faculty_user
        FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_faculty_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id       INT AUTO_INCREMENT,
    course_code     VARCHAR(20) NOT NULL,
    course_name     VARCHAR(100) NOT NULL,
    credits         INT NOT NULL,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (course_id),
    UNIQUE KEY uk_courses_code (course_code),

    CONSTRAINT chk_courses_credits
        CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE course_assignments (
    assignment_id  INT          AUTO_INCREMENT,
    course_id      INT          NOT NULL,
    faculty_id     INT          NOT NULL,
    academic_year  VARCHAR(10)  NOT NULL,
    is_active      BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (assignment_id),
    UNIQUE KEY uk_course_assignments (course_id, faculty_id, academic_year),

    CONSTRAINT fk_ca_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_ca_faculty
        FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

CREATE TABLE course_schedule (
    schedule_id   INT     AUTO_INCREMENT,
    course_id     INT     NOT NULL,
    day_of_week   ENUM('MONDAY','TUESDAY','WEDNESDAY','THURSDAY','FRIDAY','SATURDAY') NOT NULL,
    start_time    TIME    NOT NULL,
    end_time      TIME    NOT NULL,

    PRIMARY KEY (schedule_id),
    UNIQUE KEY uk_schedule (course_id, day_of_week, start_time),

    CONSTRAINT fk_schedule_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),

    CONSTRAINT chk_schedule_time CHECK (end_time > start_time)
);

CREATE TABLE enrollments (
    enrollment_id    INT      AUTO_INCREMENT,
    student_id       INT      NOT NULL,
    course_id        INT      NOT NULL,
    enrollment_date  DATE     NOT NULL,
    is_active        BOOLEAN  NOT NULL DEFAULT TRUE,
    created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (enrollment_id),
    UNIQUE KEY uk_enrollments (student_id, course_id),

    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE attendance (
    attendance_id  INT     AUTO_INCREMENT,
    student_id     INT     NOT NULL,
    course_id      INT     NOT NULL,
    attendance_date DATE   NOT NULL,
    status         ENUM('PRESENT', 'ABSENT') NOT NULL,
    marked_by      INT     NOT NULL,
    created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (attendance_id),
    UNIQUE KEY uk_attendance (student_id, course_id, attendance_date),

    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_attendance_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_attendance_faculty
        FOREIGN KEY (marked_by) REFERENCES faculty(faculty_id),

    INDEX idx_attendance_course_date (course_id, attendance_date)
);

CREATE TABLE exams (
    exam_id              INT AUTO_INCREMENT,
    course_id            INT NOT NULL,
    exam_type            ENUM('T1', 'T2', 'T3', 'T4') NOT NULL,
    exam_date            DATE NOT NULL,
    total_marks          INT NOT NULL,
    is_marks_entry_open  BOOLEAN NOT NULL DEFAULT FALSE,
    created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (exam_id),
    UNIQUE KEY uk_exams (course_id, exam_type),

    CONSTRAINT fk_exams_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),

    CONSTRAINT chk_exams_marks CHECK (total_marks > 0)
);


CREATE TABLE results (
    result_id       INT            AUTO_INCREMENT,
    exam_id         INT            NOT NULL,
    student_id      INT            NOT NULL,
    marks_obtained  DECIMAL(5,2)   NOT NULL,
    grade           VARCHAR(5)     NULL,
    grade_point     DECIMAL(3,1)   NULL,
    updated_by      INT            NULL,
    created_at      DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (result_id),
    UNIQUE KEY uk_results (exam_id, student_id),

    CONSTRAINT fk_results_exam
        FOREIGN KEY (exam_id) REFERENCES exams(exam_id),
   CONSTRAINT fk_results_student
       FOREIGN KEY (student_id) REFERENCES students(student_id),

   CONSTRAINT fk_results_updated_by
       FOREIGN KEY (updated_by) REFERENCES faculty(faculty_id),

    CONSTRAINT chk_results_marks CHECK (marks_obtained >= 0)
);
CREATE TABLE result_update_history (
    history_id       INT AUTO_INCREMENT,
    result_id        INT NOT NULL,
    exam_id          INT NOT NULL,
    student_id       INT NOT NULL,
    faculty_id       INT NOT NULL,
    old_marks        DECIMAL(5,2) NOT NULL,
    new_marks        DECIMAL(5,2) NOT NULL,
    old_grade        VARCHAR(5) NULL,
    new_grade        VARCHAR(5) NULL,
    changed_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (history_id),

    CONSTRAINT fk_history_result
        FOREIGN KEY (result_id) REFERENCES results(result_id),

    CONSTRAINT fk_history_exam
        FOREIGN KEY (exam_id) REFERENCES exams(exam_id),

    CONSTRAINT fk_history_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),

    CONSTRAINT fk_history_faculty
        FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
);

CREATE TABLE fee_structures (
    fee_structure_id  INT AUTO_INCREMENT,
    fee_type          VARCHAR(50) NOT NULL,
    amount            DECIMAL(10,2) NOT NULL,
    is_active         BOOLEAN NOT NULL DEFAULT TRUE,
    created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (fee_structure_id),
    UNIQUE KEY uk_fee_type (fee_type),

    CONSTRAINT chk_fs_amount CHECK (amount > 0)
);

CREATE TABLE fee_records (
    fee_record_id  INT AUTO_INCREMENT,
    student_id     INT NOT NULL,
    total_amount   DECIMAL(10,2) NOT NULL,
    amount_paid    DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    status         ENUM('UNPAID', 'PAID') NOT NULL DEFAULT 'UNPAID',
    due_date       DATE NOT NULL,
    created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (fee_record_id),
    UNIQUE KEY uk_fee_record_student (student_id),

    CONSTRAINT fk_fr_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),

    CONSTRAINT chk_fr_amounts
        CHECK (amount_paid = 0 OR amount_paid = total_amount)
);

CREATE TABLE fee_payments (
    payment_id      INT            AUTO_INCREMENT,
    fee_record_id   INT            NOT NULL,
    amount          DECIMAL(10,2)  NOT NULL,
    payment_date    DATE           NOT NULL,
    payment_method  ENUM('CASH', 'ONLINE', 'CHEQUE') NOT NULL,
    created_at      DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (payment_id),

    CONSTRAINT fk_fp_fee_record
        FOREIGN KEY (fee_record_id) REFERENCES fee_records(fee_record_id),

    CONSTRAINT chk_fp_amount CHECK (amount > 0)
);

CREATE TABLE notices (
    notice_id              INT          AUTO_INCREMENT,
    title                  VARCHAR(200) NOT NULL,
    content                TEXT         NOT NULL,
    posted_by              INT          NOT NULL,
    target_audience        ENUM('ALL', 'DEPARTMENT', 'SEMESTER', 'DEPARTMENT_SEMESTER') NOT NULL,
    target_department_id   INT          NULL,
    target_semester        INT          NULL,
    posted_date            DATE         NOT NULL,
    is_active              BOOLEAN      NOT NULL DEFAULT TRUE,

    PRIMARY KEY (notice_id),

    CONSTRAINT fk_notices_posted_by
        FOREIGN KEY (posted_by) REFERENCES users(user_id),
    CONSTRAINT fk_notices_department
        FOREIGN KEY (target_department_id) REFERENCES departments(department_id),

    INDEX idx_notices_date (posted_date DESC)
);


-- ==========================================
-- Triggers and Stored Procedures (Phase 5)
-- ==========================================

DELIMITER //
-- PROCEDURE
CREATE PROCEDURE GetAttendanceDefaulters()
BEGIN
    SELECT
        s.student_id,
        s.enrollment_number,
        s.name AS student_name,
        c.course_code,
        c.course_name,

        COUNT(CASE WHEN a.status = 'PRESENT' THEN 1 END)
            AS attended_classes,

        COUNT(a.attendance_id)
            AS total_classes,

        ROUND(
            COUNT(CASE WHEN a.status = 'PRESENT' THEN 1 END)
            * 100.0
            / COUNT(a.attendance_id),
            2
        ) AS attendance_percentage

    FROM attendance a

    JOIN students s
        ON a.student_id = s.student_id

    JOIN courses c
        ON a.course_id = c.course_id

    WHERE s.is_active = TRUE

    GROUP BY
        s.student_id,
        s.enrollment_number,
        s.name,
        c.course_id,
        c.course_code,
        c.course_name

    HAVING attendance_percentage < 75

    ORDER BY attendance_percentage ASC;
END //

DELIMITER ;

DELIMITER //

-- TRIGGER TO CHANGE PAYMENT STATUS
CREATE TRIGGER BeforeFullFeePayment
BEFORE INSERT ON fee_payments
FOR EACH ROW
BEGIN
    DECLARE fee_total DECIMAL(10,2);
    DECLARE fee_status VARCHAR(10);

    SELECT total_amount, status
    INTO fee_total, fee_status
    FROM fee_records
    WHERE fee_record_id = NEW.fee_record_id;

    IF fee_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Fee record does not exist.';
    END IF;

    IF fee_status = 'PAID' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This fee record is already paid.';
    END IF;

    IF NEW.amount <> fee_total THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only full fee payment is allowed.';
    END IF;
END //

CREATE TRIGGER AfterFullFeePayment
AFTER INSERT ON fee_payments
FOR EACH ROW
BEGIN
    UPDATE fee_records
    SET amount_paid = total_amount,
        status = 'PAID'
    WHERE fee_record_id = NEW.fee_record_id;
END //

DELIMITER ;

-- STORED FUNCTION TO CALCULATE SPI
DELIMITER //

CREATE FUNCTION CalculateSPI(student_id_input INT)
RETURNS DECIMAL(4,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE calculated_spi DECIMAL(4,2);

    SELECT COALESCE(
        SUM(
            CASE
                WHEN subject_percentage >= 90 THEN 10
                WHEN subject_percentage >= 80 THEN 9
                WHEN subject_percentage >= 70 THEN 8
                WHEN subject_percentage >= 60 THEN 7
                WHEN subject_percentage >= 50 THEN 6
                WHEN subject_percentage >= 40 THEN 5
                ELSE 0
            END * credits
        ) / NULLIF(SUM(credits), 0),
        0.00
    )
    INTO calculated_spi

    FROM (
        SELECT
            c.course_id,
            c.credits,

            (
                SUM(r.marks_obtained) * 100.0
                / NULLIF(SUM(e.total_marks), 0)
            ) AS subject_percentage

        FROM results r
        JOIN exams e
            ON r.exam_id = e.exam_id
        JOIN courses c
            ON e.course_id = c.course_id

        WHERE r.student_id = student_id_input

        GROUP BY c.course_id, c.credits
    ) AS subject_results;

    RETURN calculated_spi;
END //

DELIMITER ;

DELIMITER //
-- TRIGGER TO ADD MARKS CHANGE HISTORY
CREATE TRIGGER AfterResultMarksUpdate
AFTER UPDATE ON results
FOR EACH ROW
BEGIN
    IF NOT (OLD.marks_obtained <=> NEW.marks_obtained) THEN

        INSERT INTO result_update_history (
            result_id,
            exam_id,
            student_id,
            faculty_id,
            old_marks,
            new_marks,
            old_grade,
            new_grade
        )
        VALUES (
            NEW.result_id,
            NEW.exam_id,
            NEW.student_id,
            NEW.updated_by,
            OLD.marks_obtained,
            NEW.marks_obtained,
            OLD.grade,
            NEW.grade
        );

    END IF;
END //

DELIMITER ;
