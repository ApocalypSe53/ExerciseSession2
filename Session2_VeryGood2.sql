create database ElearningDB;

CREATE TABLE elearning.Students
(
    student_id serial PRIMARY KEY,
    first_name VARCHAR(50)         NOT NULL,
    last_name  VARCHAR(50)         NOT NULL,
    email      VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE elearning.Instructors
(
    instructor_id serial PRIMARY KEY,
    first_name    VARCHAR(50)         NOT NULL,
    last_name     VARCHAR(50)         NOT NULL,
    email         VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE elearning.Courses
(
    course_id     serial PRIMARY KEY,
    course_name   VARCHAR(100) NOT NULL,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES elearning.Instructors (instructor_id)
);

CREATE TABLE elearning.Enrollments
(
    enrollment_id serial PRIMARY KEY,
    student_id    INT,
    course_id     INT,
    enroll_date   DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES elearning.Students (student_id),
    FOREIGN KEY (course_id) REFERENCES elearning.Courses (course_id)
);

CREATE TABLE elearning.Assignments
(
    assignment_id serial PRIMARY KEY,
    course_id     INT,
    title         VARCHAR(100) NOT NULL,
    due_date      DATE     NOT NULL,
    FOREIGN KEY (course_id) REFERENCES elearning.Courses (course_id)
);

CREATE TABLE elearning.Submissions
(
    submission_id   serial PRIMARY KEY,
    assignment_id   INT,
    student_id      INT,
    submission_date DATE NOT NULL,
    grade           DECIMAL(5, 2) CHECK (grade >= 0 AND grade <= 100),
    FOREIGN KEY (assignment_id) REFERENCES elearning.Assignments (assignment_id),
    FOREIGN KEY (student_id) REFERENCES elearning.Students (student_id)
);