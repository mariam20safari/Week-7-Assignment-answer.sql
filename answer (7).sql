-- WEEK 7 DATABASE ASSIGNMENT
-- DATABASE DESIGN AND NORMALIZATION

USE sales;

-- QUESTION 1: ACHIEVING FIRST NORMAL FORM (1NF)

-- Create a normalized table with one product per row
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    PRIMARY KEY (OrderID, Product)
);

-- Insert normalized records
INSERT INTO ProductDetail_1NF
    (OrderID, CustomerName, Product)
VALUES
    (101, 'John Doe', 'Laptop'),
    (101, 'John Doe', 'Mouse'),
    (102, 'Jane Smith', 'Tablet'),
    (102, 'Jane Smith', 'Keyboard'),
    (102, 'Jane Smith', 'Mouse'),
    (103, 'Emily Clark', 'Phone');

-- Check Question 1 results
SELECT * FROM ProductDetail_1NF;


-- QUESTION 2: ACHIEVING SECOND NORMAL FORM (2NF)

-- CustomerName depends only on OrderID.
-- Separate order information from product and quantity information.

-- Create Orders table
CREATE TABLE Orders_2NF (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert order records
INSERT INTO Orders_2NF (OrderID, CustomerName)
VALUES
    (101, 'John Doe'),
    (102, 'Jane Smith'),
    (103, 'Emily Clark');


-- Create OrderItems table
CREATE TABLE OrderItems_2NF (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders_2NF(OrderID)
);

-- Insert order item records
INSERT INTO OrderItems_2NF (OrderID, Product, Quantity)
VALUES
    (101, 'Laptop', 2),
    (101, 'Mouse', 1),
    (102, 'Tablet', 3),
    (102, 'Keyboard', 1),
    (102, 'Mouse', 2),
    (103, 'Phone', 1);

-- Check Question 2 results
SELECT * FROM Orders_2NF;
SELECT * FROM OrderItems_2NF;
