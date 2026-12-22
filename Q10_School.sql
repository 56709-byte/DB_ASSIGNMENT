CREATE DATABASE Prijan_School;
GO
USE Prijan_School;
GO

CREATE TABLE Prijan_Teacher (
    teacher_id    INT          IDENTITY(1,1) PRIMARY KEY,
    full_name     VARCHAR(100),
    phone         VARCHAR(20),
    qualification VARCHAR(100)
);

CREATE TABLE Prijan_Subject (
    subject_id   INT          IDENTITY(1,1) PRIMARY KEY,
    subject_name VARCHAR(100),
    subject_code VARCHAR(15)
);

CREATE TABLE Prijan_BusRoute (
    route_id     INT          IDENTITY(1,1) PRIMARY KEY,
    route_name   VARCHAR(100),
    driver_name  VARCHAR(100),
    driver_phone VARCHAR(20),
    bus_number   VARCHAR(20)
);

CREATE TABLE Prijan_Class (
    class_id         INT         IDENTITY(1,1) PRIMARY KEY,
    class_teacher_id INT         REFERENCES Prijan_Teacher(teacher_id),
    class_name       VARCHAR(30),
    academic_year    VARCHAR(9)
);

CREATE TABLE Prijan_Student (
    student_id     INT          IDENTITY(1,1) PRIMARY KEY,
    class_id       INT          REFERENCES Prijan_Class(class_id),
    route_id       INT          REFERENCES Prijan_BusRoute(route_id),
    full_name      VARCHAR(100),
    gender         VARCHAR(10),
    section        VARCHAR(5),
    guardian_name  VARCHAR(100),
    guardian_phone VARCHAR(20)
);

CREATE TABLE Prijan_TeachingAssignment (
    teacher_id INT REFERENCES Prijan_Teacher(teacher_id),
    subject_id INT REFERENCES Prijan_Subject(subject_id),
    class_id   INT REFERENCES Prijan_Class(class_id),
    PRIMARY KEY (teacher_id, subject_id, class_id)
);