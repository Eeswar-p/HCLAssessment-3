-- Sample data insertion

USE hcl_sql_assessment3;

-- Clear existing data
DELETE FROM Project;
DELETE FROM Employee;
DELETE FROM Department;
DELETE FROM Account;

-- Insert Departments
INSERT INTO Department (Department_ID, Department_Name) VALUES
    (101, 'CSE'),
    (102, 'ECE'),
    (103, 'EEE'),
    (104, 'IT');

-- Insert Employees
INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City) VALUES
    (1, 'Ravi',  101, 45000.00, 'Vijayawada'),
    (2, 'Priya', 102, 55000.00, 'Hyderabad'),
    (3, 'Kiran', 101, 60000.00, 'Guntur'),
    (4, 'Sita',  103, 40000.00, 'Vijayawada'),
    (5, 'Arjun', NULL, 35000.00, 'Chennai'),
    (6, 'Meena', 104, 65000.00, 'Hyderabad');

-- Insert Projects
INSERT INTO Project (Project_ID, Project_Name, Department_ID, Budget) VALUES
    (201, 'Automation',       101, 500000.00),
    (202, 'AI Project',       102, 800000.00),
    (203, 'Cloud Migration',  104, 600000.00),
    (204, 'Security Testing', 101, 400000.00);

-- Insert Accounts
INSERT INTO Account (Account_ID, Account_Holder, Balance) VALUES
    ('A', 'Account A', 20000.00),
    ('B', 'Account B', 10000.00);

-- Verify data
SELECT * FROM Department ORDER BY Department_ID;
SELECT * FROM Employee ORDER BY Employee_ID;
SELECT * FROM Project ORDER BY Project_ID;
SELECT * FROM Account ORDER BY Account_ID;
