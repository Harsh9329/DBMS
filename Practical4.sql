-- Create Database for Practical
CREATE DATABASE PracticalAggregateDB;
USE PracticalAggregateDB;

-- Create Sales Table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    Region VARCHAR(30)
);

-- Insert Sample Data
INSERT INTO Sales VALUES (1, 'Laptop', 2, 50000, 'West');
INSERT INTO Sales VALUES (2, 'Laptop', 1, 52000, 'East');
INSERT INTO Sales VALUES (3, 'Mobile', 5, 15000, 'West');
INSERT INTO Sales VALUES (4, 'Mobile', 3, 16000, 'East');
INSERT INTO Sales VALUES (5, 'Tablet', 4, 20000, 'North');
INSERT INTO Sales VALUES (6, 'Tablet', 2, 21000, 'West');
INSERT INTO Sales VALUES (7, 'Laptop', 3, 48000, 'North');

-- ==========================================
-- Aggregate Functions with GROUP BY
-- ==========================================

-- Total Sales Amount per Product
SELECT Product, SUM(Quantity * Price) AS TotalSales
FROM Sales
GROUP BY Product;

-- Average Price per Product
SELECT Product, AVG(Price) AS AvgPrice
FROM Sales
GROUP BY Product;

-- Count of Sales per Region
SELECT Region, COUNT(*) AS NumSales
FROM Sales
GROUP BY Region;

-- Maximum and Minimum Price per Product
SELECT Product, MAX(Price) AS MaxPrice, MIN(Price) AS MinPrice
FROM Sales
GROUP BY Product;

-- ==========================================
-- Using HAVING Clause
-- ==========================================

-- Products with Total Sales greater than 100000
SELECT Product, SUM(Quantity * Price) AS TotalSales
FROM Sales
GROUP BY Product
HAVING SUM(Quantity * Price) > 100000;

-- Regions with more than 2 sales records
SELECT Region, COUNT(*) AS NumSales
FROM Sales
GROUP BY Region
HAVING COUNT(*) > 2;
