-- Create Database for Practical
CREATE DATABASE PracticalSubqueryDB;
USE PracticalSubqueryDB;

-- Create Departments Table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- Create Employees Table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- Insert Data into Departments
INSERT INTO Departments VALUES (1, 'IT');
INSERT INTO Departments VALUES (2, 'HR');
INSERT INTO Departments VALUES (3, 'Finance');

-- Insert Data into Employees
INSERT INTO Employees VALUES (101, 'Harshal', 50000, 1);
INSERT INTO Employees VALUES (102, 'Shubbu', 60000, 2);
INSERT INTO Employees VALUES (103, 'Amit', 45000, 3);
INSERT INTO Employees VALUES (104, 'Ravi', 55000, 1);
INSERT INTO Employees VALUES (105, 'Sneha', 65000, 2);

-- ==========================================
-- SUBQUERY EXAMPLES
-- ==========================================

-- 1. Find employees who earn more than the average salary
SELECT Name, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- 2. Find employees working in departments located in 'IT'
SELECT Name, DeptID
FROM Employees
WHERE DeptID = (SELECT DeptID FROM Departments WHERE DeptName = 'IT');

-- 3. Find employees whose salary is equal to the maximum salary
SELECT Name, Salary
FROM Employees
WHERE Salary = (SELECT MAX(Salary) FROM Employees);

-- 4. Find departments that have employees
SELECT DeptName
FROM Departments
WHERE DeptID IN (SELECT DISTINCT DeptID FROM Employees);

-- 5. Find employees who earn more than Ravi
SELECT Name, Salary
FROM Employees
WHERE Salary > (SELECT Salary FROM Employees WHERE Name = 'Ravi');

-- 6. Correlated Subquery: Find employees whose salary is above the average salary of their department
SELECT Name, Salary, DeptID
FROM Employees E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);
