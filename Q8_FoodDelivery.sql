CREATE DATABASE Prijan_FoodDelivery;
GO
USE Prijan_FoodDelivery;
GO

CREATE TABLE Prijan_Customer (
    customer_id INT          PRIMARY KEY,
    full_name   VARCHAR(100),
    email       VARCHAR(100),
    phone       VARCHAR(20)
);

CREATE TABLE Prijan_Restaurant (
    restaurant_id INT          PRIMARY KEY,
    name          VARCHAR(100),
    cuisine_type  VARCHAR(50),
    address       VARCHAR(200),
    phone         VARCHAR(20)
);

CREATE TABLE Prijan_Rider (
    rider_id       INT          PRIMARY KEY,
    full_name      VARCHAR(100),
    phone          VARCHAR(20),
    vehicle_number VARCHAR(20)
);

CREATE TABLE Prijan_MenuItem (
    item_id       INT          PRIMARY KEY,
    restaurant_id INT          REFERENCES Prijan_Restaurant(restaurant_id),
    name          VARCHAR(100),
    price         DECIMAL(8,2),
    is_available  BIT
);

CREATE TABLE Prijan_Order (
    order_id         INT           PRIMARY KEY,
    customer_id      INT           REFERENCES Prijan_Customer(customer_id),
    restaurant_id    INT           REFERENCES Prijan_Restaurant(restaurant_id),
    rider_id         INT           REFERENCES Prijan_Rider(rider_id),
    order_time       DATETIME,
    delivery_address VARCHAR(200),
    payment_method   VARCHAR(30),
    status           VARCHAR(20),
    total_amount     DECIMAL(10,2),
    rating           INT
);

CREATE TABLE Prijan_OrderItem (
    order_id INT REFERENCES Prijan_Order(order_id),
    item_id  INT REFERENCES Prijan_MenuItem(item_id),
    quantity INT,
    PRIMARY KEY (order_id, item_id)
);