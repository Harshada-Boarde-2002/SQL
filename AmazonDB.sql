-- 1. Create Database 
CREATE DATABASE AmazonDB;
USE AmazonDB;

-- 2. Customers Table
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    City VARCHAR(50)
);

-- 3. Products Table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- 4. Orders Table
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 5. OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    TotalPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 6. Payments Table
CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    PaymentDate DATE,
    Amount DECIMAL(10,2),
    Method VARCHAR(20),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- 7. Sellers Table
CREATE TABLE Sellers (
    SellerID INT AUTO_INCREMENT PRIMARY KEY,
    SellerName VARCHAR(100),
    Rating DECIMAL(3,2),
    Location VARCHAR(50)
);
-- Customers
INSERT INTO Customers (FullName, Email, Phone, City) VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Mumbai'),
('Priya Mehta', 'priya@gmail.com', '9123456789', 'Delhi'),
('Ankit Joshi', 'ankit@gmail.com', '9988776655', 'Pune');

-- Products
INSERT INTO Products (ProductName, Category, Price, Stock) VALUES
('iPhone 14', 'Electronics', 70000, 50),
('Samsung Galaxy S23', 'Electronics', 65000, 40),
('Nike Shoes', 'Fashion', 5000, 100),
('Levi’s Jeans', 'Fashion', 3000, 80);

-- Sellers
INSERT INTO Sellers (SellerName, Rating, Location) VALUES
('TechWorld', 4.5, 'Mumbai'),
('FashionHub', 4.2, 'Delhi'),
('MobileMart', 4.7, 'Pune');

-- Orders
INSERT INTO Orders (CustomerID, OrderDate, Status) VALUES
(1, '2026-06-20', 'Delivered'),
(2, '2026-06-21', 'Shipped'),
(3, '2026-06-22', 'Pending');

-- OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES
(1, 1, 1, 70000),
(2, 3, 2, 10000),
(3, 4, 1, 3000);

-- Payments
INSERT INTO Payments (OrderID, PaymentDate, Amount, Method) VALUES
(1, '2026-06-20', 70000, 'Credit Card'),
(2, '2026-06-21', 10000, 'UPI'),
(3, '2026-06-22', 3000, 'Cash');
Select * FROM Payments;
Select * FROM Sellers;