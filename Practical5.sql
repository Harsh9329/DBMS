-- Create Database for Practical
CREATE DATABASE PracticalJoinViewDB;
USE PracticalJoinViewDB;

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

-- ==========================================
-- JOIN OPERATIONS
-- ==========================================

-- INNER JOIN: Employees with their Departments
SELECT Employees.Name, Departments.DeptName
FROM Employees
INNER JOIN Departments ON Employees.DeptID = Departments.DeptID;

-- LEFT JOIN: All Employees, even if no Department
SELECT Employees.Name, Departments.DeptName
FROM Employees
LEFT JOIN Departments ON Employees.DeptID = Departments.DeptID;

-- RIGHT JOIN: All Departments, even if no Employees
SELECT Employees.Name, Departments.DeptName
FROM Employees
RIGHT JOIN Departments ON Employees.DeptID = Departments.DeptID;

-- FULL OUTER JOIN (syntax may vary by SQL system)
-- Shows all Employees and Departments, matching where possible
SELECT Employees.Name, Departments.DeptName
FROM Employees
FULL OUTER JOIN Departments ON Employees.DeptID = Departments.DeptID;

-- CROSS JOIN: Cartesian product of Employees and Departments
SELECT Employees.Name, Departments.DeptName
FROM Employees
CROSS JOIN Departments;

-- SELF JOIN: Compare Employees within same table
SELECT E1.Name AS Employee1, E2.Name AS Employee2
FROM Employees E1
JOIN Employees E2 ON E1.DeptID = E2.DeptID
WHERE E1.EmpID <> E2.EmpID;

-- ==========================================
-- VIEWS
-- ==========================================

-- Create a View: Employee Salary Summary
CREATE VIEW EmpSalaryView AS
SELECT DeptID, AVG(Salary) AS AvgSalary, MAX(Salary) AS MaxSalary, MIN(Salary) AS MinSalary
FROM Employees
GROUP BY DeptID;

-- Query the View
SELECT * FROM EmpSalaryView;

-- Update View (replace definition)
CREATE OR REPLACE VIEW EmpSalaryView AS
SELECT DeptID, COUNT(*) AS NumEmployees, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DeptID;

-- Drop View
DROP VIEW EmpSalaryView;
