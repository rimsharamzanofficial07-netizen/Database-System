-- 3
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

USE BookstoreDB;
SHOW TABLES;
```[cite: 28, 29, 30, 31, 32, 33, 34, 35, 36]
