-- Module 5: SQL & Database
-- Project: Customer Order Tracking System
-- Database: CustomerOrderDB
-- SQL Server

-- NOTE:
-- Run this setup script only once.
-- If the database already exists, use a new database name or remove the
-- existing database before running the CREATE DATABASE statement again.

-- 1. Create and select the database
CREATE DATABASE CustomerOrderDB;
GO

USE CustomerOrderDB;
GO

-- 2. Create Customers table
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL
);
GO

-- 3. Create Orders table
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);
GO

-- 4. Insert customer records
INSERT INTO Customers (CustomerID, CustomerName, City)
VALUES
    (1, 'Arjun', 'Salem'),
    (2, 'Priya', 'Erode'),
    (3, 'Karthik', 'Salem'),
    (4, 'Divya', 'Rasipuram');
GO

-- 5. Insert order records
INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount)
VALUES
    (101, 1, '2026-11-10', 2500.00),
    (102, 1, '2026-11-15', 1200.00),
    (103, 2, '2026-11-18', 4500.00),
    (104, 4, '2026-12-01', 800.00);
GO

-- 6. Verify the inserted data
SELECT * FROM Customers;
SELECT * FROM Orders;
GO

-- TASK 1: Active Orders (INNER JOIN)
-- Returns orders with their customer details.
SELECT
    O.OrderID,
    C.CustomerName,
    C.City,
    O.Amount
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID;
GO

-- TASK 2: Inactive Customers (LEFT JOIN)
-- Returns customers who have never placed an order.
SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;
GO

-- TASK 3: Customer Spending Summary (LEFT JOIN + GROUP BY)
-- Includes every customer. Customers with no orders show 0 orders and 0 spent.
SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    ISNULL(SUM(O.Amount), 0) AS TotalAmountSpent
FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName
ORDER BY
    C.CustomerID;
GO
