CREATE DATABASE Prijan_Airline;
GO
USE Prijan_Airline;
GO

CREATE TABLE Prijan_Aircraft (
    aircraft_id     INT         PRIMARY KEY,
    model           VARCHAR(50),
    registration_no VARCHAR(20),
    total_seats     INT
);

CREATE TABLE Prijan_Passenger (
    passenger_id INT          PRIMARY KEY,
    full_name    VARCHAR(100),
    passport_no  VARCHAR(20),
    email        VARCHAR(100),
    phone        VARCHAR(20)
);

CREATE TABLE Prijan_CrewMember (
    crew_id   INT          PRIMARY KEY,
    full_name VARCHAR(100),
    role      VARCHAR(30),
    phone     VARCHAR(20)
);

CREATE TABLE Prijan_Flight (
    flight_id      INT         PRIMARY KEY,
    aircraft_id    INT         REFERENCES Prijan_Aircraft(aircraft_id),
    flight_number  VARCHAR(10),
    origin         VARCHAR(50),
    destination    VARCHAR(50),
    departure_time DATETIME,
    arrival_time   DATETIME
);

CREATE TABLE Prijan_Ticket (
    ticket_id      INT           PRIMARY KEY,
    passenger_id   INT           REFERENCES Prijan_Passenger(passenger_id),
    flight_id      INT           REFERENCES Prijan_Flight(flight_id),
    seat_number    VARCHAR(5),
    travel_class   VARCHAR(20),
    baggage_weight DECIMAL(5,2),
    fare           DECIMAL(10,2),
    payment_status VARCHAR(15)
);

CREATE TABLE Prijan_FlightCrew (
    flight_id INT REFERENCES Prijan_Flight(flight_id),
    crew_id   INT REFERENCES Prijan_CrewMember(crew_id),
    PRIMARY KEY (flight_id, crew_id)
);