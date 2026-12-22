CREATE DATABASE Prijan_Library;
GO
USE Prijan_Library;
GO

CREATE TABLE Prijan_Book (
    isbn      VARCHAR(20)  PRIMARY KEY,
    title     VARCHAR(200),
    publisher VARCHAR(100),
    edition   VARCHAR(20),
    price     DECIMAL(8,2)
);

CREATE TABLE Prijan_Author (
    author_id INT          PRIMARY KEY,
    full_name VARCHAR(100),
    country   VARCHAR(50)
);

CREATE TABLE Prijan_Member (
    member_id INT          PRIMARY KEY,
    full_name VARCHAR(100),
    email     VARCHAR(100),
    phone     VARCHAR(20)
);

CREATE TABLE Prijan_Staff (
    staff_id  INT          PRIMARY KEY,
    full_name VARCHAR(100),
    position  VARCHAR(50),
    phone     VARCHAR(20)
);

CREATE TABLE Prijan_BookAuthor (
    isbn      VARCHAR(20) REFERENCES Prijan_Book(isbn),
    author_id INT         REFERENCES Prijan_Author(author_id),
    PRIMARY KEY (isbn, author_id)
);

CREATE TABLE Prijan_Loan (
    loan_id     INT          PRIMARY KEY,
    isbn        VARCHAR(20)  REFERENCES Prijan_Book(isbn),
    member_id   INT          REFERENCES Prijan_Member(member_id),
    staff_id    INT          REFERENCES Prijan_Staff(staff_id),
    issue_date  DATE,
    due_date    DATE,
    return_date DATE,
    fine_amount DECIMAL(8,2)
);
