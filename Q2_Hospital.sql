CREATE DATABASE Prijan_Hospital;
GO
USE Prijan_Hospital;
GO

CREATE TABLE Prijan_Department (
    department_id INT          PRIMARY KEY,
    name          VARCHAR(100),
    location      VARCHAR(100)
);

CREATE TABLE Prijan_Patient (
    patient_id    INT          PRIMARY KEY,
    full_name     VARCHAR(100),
    gender        VARCHAR(10),
    date_of_birth DATE,
    phone         VARCHAR(20),
    room_number   VARCHAR(10)
);

CREATE TABLE Prijan_Doctor (
    doctor_id      INT          PRIMARY KEY,
    department_id  INT          REFERENCES Prijan_Department(department_id),
    full_name      VARCHAR(100),
    specialization VARCHAR(100),
    phone          VARCHAR(20)
);

CREATE TABLE Prijan_Bill (
    bill_id        INT           PRIMARY KEY,
    patient_id     INT           REFERENCES Prijan_Patient(patient_id),
    bill_date      DATE,
    total_amount   DECIMAL(10,2),
    payment_status VARCHAR(15)
);

CREATE TABLE Prijan_Appointment (
    appointment_id   INT          PRIMARY KEY,
    patient_id       INT          REFERENCES Prijan_Patient(patient_id),
    doctor_id        INT          REFERENCES Prijan_Doctor(doctor_id),
    appointment_date DATETIME,
    diagnosis        VARCHAR(200),
    prescription     VARCHAR(300)
);
