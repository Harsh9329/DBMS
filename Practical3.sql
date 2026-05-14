-- Create Database for Practical
CREATE DATABASE PracticalDB;
USE PracticalDB;

-- Create Table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2),
    Dept VARCHAR(30)
);

-- ================================
-- a) DATA MANIPULATION (DML)
-- ================================

-- INSERT records
INSERT INTO Employees VALUES (1, 'Harshal', 50000, 'IT');
INSERT INTO Employees VALUES (2, 'Shubbu', 60000, 'HR');
INSERT INTO Employees VALUES (3, 'Amit', 45000, 'Finance');

-- UPDATE record (Arithmetic operator)
UPDATE Employees SET Salary = Salary + 5000 WHERE Dept = 'IT';

-- DELETE record (Logical operator)
DELETE FROM Employees WHERE Salary < 50000 AND Dept = 'Finance';

-- Pattern Matching (LIKE)
SELECT * FROM Employees WHERE Name LIKE 'H%';

-- String Functions
SELECT UPPER(Name) AS UpperName, LENGTH(Name) AS NameLength FROM Employees;

-- Set Operators (UNION, INTERSECT, EXCEPT)
-- Note: INTERSECT/EXCEPT may vary by SQL dialect
SELECT Dept FROM Employees WHERE Dept = 'IT'
UNION
SELECT Dept FROM Employees WHERE Dept = 'HR';

-- ================================
-- b) ACCESS CONTROL (DCL)
-- ================================

-- Create a new user (syntax may vary by SQL system)
CREATE USER 'student'@'localhost' IDENTIFIED BY 'password123';

-- GRANT privileges
GRANT SELECT, INSERT, UPDATE ON PracticalDB.Employees TO 'student'@'localhost';

-- REVOKE privilege
REVOKE UPDATE ON PracticalDB.Employees FROM 'student'@'localhost';

-- Create ROLE and assign
CREATE ROLE manager_role;
GRANT ALL PRIVILEGES ON PracticalDB.* TO manager_role;
GRANT manager_role TO 'student'@'localhost';

-- ================================
-- c) TRANSACTION CONTROL (TCL)
-- ================================

-- Start Transaction
START TRANSACTION;

-- Insert inside transaction
INSERT INTO Employees VALUES (4, 'Ravi', 70000, 'IT');

-- Savepoint
SAVEPOINT sp1;

-- Update inside transaction
UPDATE Employees SET Salary = Salary - 2000 WHERE EmpID = 2;

-- Rollback to savepoint
ROLLBACK TO sp1;

-- Commit transaction
COMMIT;

-- Another transaction with rollback
START TRANSACTION;
DELETE FROM Employees WHERE EmpID = 1;
ROLLBACK;
