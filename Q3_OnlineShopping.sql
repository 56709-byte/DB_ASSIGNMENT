CREATE DATABASE Prijan_OnlineShopping;
GO
USE Prijan_OnlineShopping;
GO

CREATE TABLE Prijan_Customer (
    customer_id INT          PRIMARY KEY,
    full_name   VARCHAR(100),
    email       VARCHAR(100),
    phone       VARCHAR(20)
);

CREATE TABLE Prijan_Category (
    category_id INT          PRIMARY KEY,
    name        VARCHAR(100),
    description VARCHAR(200)
);

CREATE TABLE Prijan_Product (
    product_id     INT           PRIMARY KEY,
    category_id    INT           REFERENCES Prijan_Category(category_id),
    name           VARCHAR(150),
    price          DECIMAL(10,2),
    stock_quantity INT,
    seller_name    VARCHAR(100)
);

CREATE TABLE Prijan_Order (
    order_id         INT           PRIMARY KEY,
    customer_id      INT           REFERENCES Prijan_Customer(customer_id),
    order_date       DATETIME,
    shipping_address VARCHAR(200),
    payment_status   VARCHAR(15),
    total_amount     DECIMAL(10,2)
);

CREATE TABLE Prijan_OrderItem (
    order_item_id INT           PRIMARY KEY,
    order_id      INT           REFERENCES Prijan_Order(order_id),
    product_id    INT           REFERENCES Prijan_Product(product_id),
    quantity      INT,
    unit_price    DECIMAL(10,2)
);