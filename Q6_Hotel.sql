CREATE DATABASE Prijan_Hotel;
GO
USE Prijan_Hotel;
GO

CREATE TABLE Prijan_Branch (
    branch_id INT          PRIMARY KEY,
    name      VARCHAR(100),
    city      VARCHAR(50),
    phone     VARCHAR(20)
);

CREATE TABLE Prijan_Guest (
    guest_id  INT          PRIMARY KEY,
    full_name VARCHAR(100),
    email     VARCHAR(100),
    phone     VARCHAR(20)
);

CREATE TABLE Prijan_Room (
    room_id         INT          PRIMARY KEY,
    branch_id       INT          REFERENCES Prijan_Branch(branch_id),
    room_number     VARCHAR(10),
    room_type       VARCHAR(30),
    price_per_night DECIMAL(8,2),
    status          VARCHAR(20)
);

CREATE TABLE Prijan_Reservation (
    reservation_id INT           PRIMARY KEY,
    guest_id       INT           REFERENCES Prijan_Guest(guest_id),
    check_in_date  DATE,
    check_out_date DATE,
    total_amount   DECIMAL(10,2),
    payment_status VARCHAR(15)
);

CREATE TABLE Prijan_Employee (
    employee_id INT          PRIMARY KEY,
    branch_id   INT          REFERENCES Prijan_Branch(branch_id),
    full_name   VARCHAR(100),
    position    VARCHAR(50),
    phone       VARCHAR(20)
);

CREATE TABLE Prijan_ReservationRoom (
    reservation_id INT REFERENCES Prijan_Reservation(reservation_id),
    room_id        INT REFERENCES Prijan_Room(room_id),
    PRIMARY KEY (reservation_id, room_id)
);