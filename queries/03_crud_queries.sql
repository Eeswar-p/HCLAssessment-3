-- CRUD and filtering queries

USE hcl_sql_assessment3;

-- Show Employee table structure
SHOW CREATE TABLE Employee;

-- Insert new employee
INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES (7, 'Anil', 101, 48000.00, 'Hyderabad');

SELECT * FROM Employee WHERE Employee_ID = 7;

-- Update Ravi's salary
UPDATE Employee
SET Salary = 50000.00
WHERE Employee_ID = 1 AND Employee_Name = 'Ravi';

SELECT Employee_ID, Employee_Name, Salary
FROM Employee
WHERE Employee_ID = 1;

-- Delete employee 7
DELETE FROM Employee
WHERE Employee_ID = 7;

SELECT * FROM Employee ORDER BY Employee_ID;

-- Employees with salary > 45000
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 45000
ORDER BY Salary DESC;

-- Employees in Hyderabad or Vijayawada
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE City IN ('Hyderabad', 'Vijayawada')
ORDER BY Employee_ID;

-- Employees with salary between 40000 and 60000
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000
ORDER BY Salary;

-- Names starting with 'P'
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Employee_Name LIKE 'P%';

-- Names containing 'a'
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE LOWER(Employee_Name) LIKE '%a%'
ORDER BY Employee_ID;

-- Employees without a department
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Department_ID IS NULL;

-- Practice CRUD workflow on temporary table
CREATE TEMPORARY TABLE Practice_Employee LIKE Employee;

INSERT INTO Practice_Employee (Employee_ID, Employee_Name, Department_ID, Salary, City) VALUES
    (11, 'Neha',  101, 52000.00, 'Hyderabad'),
    (12, 'Varun', 102, 47000.00, 'Vijayawada'),
    (13, 'Pooja', 103, 61000.00, 'Chennai'),
    (14, 'Rahul', 104, 39000.00, 'Hyderabad'),
    (15, 'Divya', 101, 58000.00, 'Guntur');

UPDATE Practice_Employee SET Salary = 55000.00 WHERE Employee_ID = 11;
DELETE FROM Practice_Employee WHERE Employee_ID = 14;

SELECT * FROM Practice_Employee
WHERE Salary > 50000
  AND City IN ('Hyderabad', 'Chennai')
  AND Employee_Name LIKE '%a%';

DROP TEMPORARY TABLE Practice_Employee;
