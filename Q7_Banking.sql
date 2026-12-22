CREATE DATABASE Prijan_Banking;
GO
USE Prijan_Banking;
GO

CREATE TABLE Prijan_Branch (
    branch_id INT          PRIMARY KEY,
    name      VARCHAR(100),
    city      VARCHAR(50),
    phone     VARCHAR(20)
);

CREATE TABLE Prijan_Customer (
    customer_id   INT          PRIMARY KEY,
    full_name     VARCHAR(100),
    date_of_birth DATE,
    email         VARCHAR(100),
    phone         VARCHAR(20)
);

CREATE TABLE Prijan_Account (
    account_id     INT           PRIMARY KEY,
    branch_id      INT           REFERENCES Prijan_Branch(branch_id),
    account_number VARCHAR(20),
    account_type   VARCHAR(20),
    balance        DECIMAL(14,2),
    open_date      DATE
);

CREATE TABLE Prijan_Loan (
    loan_id          INT           PRIMARY KEY,
    customer_id      INT           REFERENCES Prijan_Customer(customer_id),
    loan_type        VARCHAR(30),
    principal_amount DECIMAL(14,2),
    interest_rate    DECIMAL(5,2),
    term_months      INT,
    guarantor_name   VARCHAR(100)
);

CREATE TABLE Prijan_AccountHolder (
    account_id  INT REFERENCES Prijan_Account(account_id),
    customer_id INT REFERENCES Prijan_Customer(customer_id),
    PRIMARY KEY (account_id, customer_id)
);

CREATE TABLE Prijan_Transaction (
    transaction_id INT           PRIMARY KEY,
    account_id     INT           REFERENCES Prijan_Account(account_id),
    txn_type       VARCHAR(20),
    amount         DECIMAL(14,2),
    txn_date       DATETIME
);