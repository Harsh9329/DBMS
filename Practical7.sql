-- Create Database for Practical
CREATE DATABASE PracticalCursorDB;
USE PracticalCursorDB;

-- Create Employees Table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2),
    Dept VARCHAR(30)
);

-- Insert Sample Data
INSERT INTO Employees VALUES (101, 'Harshal', 50000, 'IT');
INSERT INTO Employees VALUES (102, 'Shubbu', 60000, 'HR');
INSERT INTO Employees VALUES (103, 'Amit', 45000, 'Finance');
INSERT INTO Employees VALUES (104, 'Ravi', 55000, 'IT');
INSERT INTO Employees VALUES (105, 'Sneha', 65000, 'HR');

-- ==========================================
-- STORED PROCEDURE with CURSOR
-- ==========================================

DELIMITER $$

CREATE PROCEDURE ListHighEarners(IN minSalary DECIMAL(10,2))
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE eName VARCHAR(50);
    DECLARE eSalary DECIMAL(10,2);

    -- Declare Cursor
    DECLARE cur CURSOR FOR
        SELECT Name, Salary FROM Employees WHERE Salary > minSalary;

    -- Declare handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Open Cursor
    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO eName, eSalary;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        -- Display result (in real DB, you might insert into log table)
        SELECT CONCAT('Employee: ', eName, ' | Salary: ', eSalary) AS HighEarner;
    END LOOP;

    -- Close Cursor
    CLOSE cur;
END$$

DELIMITER ;

-- Execute Stored Procedure
CALL ListHighEarners(50000);

-- ==========================================
-- FUNCTION with CURSOR (Example: Sum Salaries by Dept)
-- ==========================================

DELIMITER $$

CREATE FUNCTION SumDeptSalaries(deptName VARCHAR(30)) RETURNS DECIMAL(10,2)
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE total DECIMAL(10,2) DEFAULT 0;
    DECLARE eSalary DECIMAL(10,2);

    -- Declare Cursor
    DECLARE cur CURSOR FOR
        SELECT Salary FROM Employees WHERE Dept = deptName;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    -- Open Cursor
    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO eSalary;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        SET total = total + eSalary;
    END LOOP;

    -- Close Cursor
    CLOSE cur;

    RETURN total;
END$$

DELIMITER ;

-- Execute Function
SELECT SumDeptSalaries('HR') AS HR_TotalSalary;
