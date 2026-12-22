CREATE DATABASE Prijan_University;
GO
USE Prijan_University;
GO

CREATE TABLE Prijan_Student (
    student_id    INT          IDENTITY(1,1) PRIMARY KEY,
    full_name     VARCHAR(100),
    email         VARCHAR(100),
    program       VARCHAR(100),
    date_of_birth DATE
);

CREATE TABLE Prijan_Department (
    department_id   INT          IDENTITY(1,1) PRIMARY KEY,
    head_teacher_id INT,
    name            VARCHAR(100),
    faculty         VARCHAR(100)
);

CREATE TABLE Prijan_Teacher (
    teacher_id    INT          IDENTITY(1,1) PRIMARY KEY,
    department_id INT          REFERENCES Prijan_Department(department_id),
    full_name     VARCHAR(100),
    email         VARCHAR(100),
    phone         VARCHAR(20)
);

CREATE TABLE Prijan_Course (
    course_id       INT          IDENTITY(1,1) PRIMARY KEY,
    teacher_id      INT          REFERENCES Prijan_Teacher(teacher_id),
    prerequisite_id INT          REFERENCES Prijan_Course(course_id),
    course_code     VARCHAR(15),
    title           VARCHAR(150),
    credit_hours    INT
);

CREATE TABLE Prijan_Enrollment (
    enrollment_id INT         IDENTITY(1,1) PRIMARY KEY,
    student_id    INT         REFERENCES Prijan_Student(student_id),
    course_id     INT         REFERENCES Prijan_Course(course_id),
    semester      VARCHAR(20),
    grade         VARCHAR(2)
);

ALTER TABLE Prijan_Department ADD FOREIGN KEY (head_teacher_id) REFERENCES Prijan_Teacher(teacher_id);