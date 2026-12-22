CREATE DATABASE Prijan_MovieTicket;
GO
USE Prijan_MovieTicket;
GO

CREATE TABLE Prijan_Movie (
    movie_id         INT          PRIMARY KEY,
    title            VARCHAR(150),
    genre            VARCHAR(50),
    language         VARCHAR(30),
    duration_minutes INT,
    cast_members     VARCHAR(300)
);

CREATE TABLE Prijan_Screen (
    screen_id    INT          PRIMARY KEY,
    theatre_name VARCHAR(100),
    city         VARCHAR(50),
    screen_name  VARCHAR(30),
    total_seats  INT
);

CREATE TABLE Prijan_Customer (
    customer_id INT          PRIMARY KEY,
    full_name   VARCHAR(100),
    email       VARCHAR(100),
    phone       VARCHAR(20)
);

CREATE TABLE Prijan_Show (
    show_id      INT          PRIMARY KEY,
    movie_id     INT          REFERENCES Prijan_Movie(movie_id),
    screen_id    INT          REFERENCES Prijan_Screen(screen_id),
    show_date    DATE,
    show_time    TIME,
    ticket_price DECIMAL(8,2)
);

CREATE TABLE Prijan_Booking (
    booking_id   INT           PRIMARY KEY,
    customer_id  INT           REFERENCES Prijan_Customer(customer_id),
    show_id      INT           REFERENCES Prijan_Show(show_id),
    seat_numbers VARCHAR(100),
    food_combo   VARCHAR(100),
    offer_code   VARCHAR(20),
    payment_mode VARCHAR(20),
    total_amount DECIMAL(10,2)
);