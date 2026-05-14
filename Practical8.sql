-- Create Database
CREATE DATABASE PracticalTriggerDB;
USE PracticalTriggerDB;

-- Create Employees Table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Create Audit Table
CREATE TABLE SalaryAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    EmpID INT,
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger: Log salary changes
DELIMITER $$
CREATE TRIGGER trg_salary_update
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO SalaryAudit (EmpID, OldSalary, NewSalary)
    VALUES (OLD.EmpID, OLD.Salary, NEW.Salary);
END$$
DELIMITER ;

-- Test Trigger
INSERT INTO Employees VALUES (101, 'Harshal', 50000);
UPDATE Employees SET Salary = 55000 WHERE EmpID = 101;
SELECT * FROM SalaryAudit;
