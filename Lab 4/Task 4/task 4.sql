-- 4
CREATE DATABASE BookstoreDB;
USE BookstoreDB;

-- Table 1: Customer
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

-- Table 2: Publisher
CREATE TABLE Publisher (
    PublisherID INT PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL,
    City VARCHAR(50)
);

-- Table 3: Book
CREATE TABLE Book (
    BookID INT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Price DECIMAL(10,2),
    PublisherID INT NOT NULL,
    FOREIGN KEY (PublisherID)
        REFERENCES Publisher(PublisherID)
);

-- Table 4: Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT NOT NULL,
    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
);

-- Table 5: Order_Item
CREATE TABLE Order_Item (
    OrderID INT,
    BookID INT,
    Quantity INT NOT NULL,
    PRIMARY KEY (OrderID, BookID),
    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),
    FOREIGN KEY (BookID)
        REFERENCES Book(BookID)
);

INSERT INTO publisher VALUES (1, 'Superior Press', 'Lahore');
INSERT INTO publisher VALUES (2, 'Global Tech Books', 'Karachi');
INSERT INTO publisher VALUES (3, 'Campus Publishers', 'Islamabad');

INSERT INTO book VALUES ('9780000000011', 'Database Design Basics', 1450.00, 1);
INSERT INTO book VALUES ('9780000000028', 'SQL in Practice', 1800.00, 1);
INSERT INTO book VALUES ('9780000000035', 'Data Modeling Essentials', 2100.00, 2);
INSERT INTO book VALUES ('9780000000042', 'Learning ER Diagrams', 950.00, 3);
INSERT INTO book VALUES ('9780000000059', 'Oracle PL/SQL Handbook', 2400.00, 2);

INSERT INTO customer VALUES (1, 'ali KHAN', 'ali.khan@mail.com');
INSERT INTO customer VALUES (2, 'sara AHMED', 'sara.ahmed@mail.com');
INSERT INTO customer VALUES (3, 'hAmZa Raza', 'hamza.raza@mail.com');
INSERT INTO customer VALUES (4, 'ayesha NOOR', 'ayesha.noor@mail.com');

INSERT INTO orders VALUES (101, '2026-01-15', 1);
INSERT INTO orders VALUES (102, '2026-03-10', 2);
INSERT INTO orders VALUES (103, '2026-05-20', 1);
INSERT INTO orders VALUES (104, '2026-07-15', 3);
INSERT INTO orders VALUES (105, '2026-09-01', 2);

INSERT INTO order_item VALUES (101, '9780000000011', 1, 1450.00);
INSERT INTO order_item VALUES (101, '9780000000028', 2, 1800.00);
INSERT INTO order_item VALUES (102, '9780000000035', 1, 2100.00);
INSERT INTO order_item VALUES (103, '9780000000042', 3, 950.00);
INSERT INTO order_item VALUES (104, '9780000000028', 1, 1800.00);
INSERT INTO order_item VALUES (104, '9780000000059', 1, 2400.00);
INSERT INTO order_item VALUES (105, '9780000000011', 2, 1450.00);

SELECT * FROM customer;
SELECT * FROM orders;
SELECT * FROM order_item;
