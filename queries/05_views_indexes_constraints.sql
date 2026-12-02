-- Views, indexes, and constraints

USE hcl_sql_assessment3;

-- Create HighSalaryEmployees view
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT e.Employee_ID,
       e.Employee_Name,
       e.Department_ID,
       d.Department_Name,
       e.Salary,
       e.City
FROM Employee e
LEFT JOIN Department d
    ON e.Department_ID = d.Department_ID
WHERE e.Salary > 50000;

-- Query HighSalaryEmployees view
SELECT *
FROM HighSalaryEmployees
ORDER BY Salary DESC;

-- Recreate index on City
SET @idx_exists := (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name   = 'Employee'
      AND index_name   = 'idx_employee_city'
);
SET @drop_idx_sql := IF(
    @idx_exists > 0,
    'DROP INDEX idx_employee_city ON Employee',
    'SELECT ''idx_employee_city does not exist yet'' AS status'
);
PREPARE stmt FROM @drop_idx_sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

CREATE INDEX idx_employee_city ON Employee(City);

SHOW INDEX FROM Employee;

-- Check index usage
EXPLAIN SELECT Employee_ID, Employee_Name, City
FROM Employee
WHERE City = 'Hyderabad';

-- Clustered index: PRIMARY KEY; Non-clustered index: idx_employee_city

-- Table with PK, NOT NULL, UNIQUE, CHECK, FK
DROP TABLE IF EXISTS Employee_Badge;
CREATE TABLE Employee_Badge (
    Badge_ID      INT         NOT NULL,
    Employee_ID   INT         NOT NULL,
    Badge_Code    VARCHAR(20) NOT NULL,
    Access_Level  INT         NOT NULL,
    CONSTRAINT pk_employee_badge PRIMARY KEY (Badge_ID),
    CONSTRAINT uq_badge_code     UNIQUE (Badge_Code),
    CONSTRAINT uq_badge_emp      UNIQUE (Employee_ID),
    CONSTRAINT chk_access_level  CHECK (Access_Level BETWEEN 1 AND 5),
    CONSTRAINT fk_badge_employee FOREIGN KEY (Employee_ID)
        REFERENCES Employee(Employee_ID)
        ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO Employee_Badge (Badge_ID, Employee_ID, Badge_Code, Access_Level) VALUES
    (1001, 1, 'HCL-001', 3),
    (1002, 2, 'HCL-002', 4);

SELECT * FROM Employee_Badge;

-- Demo ON DELETE CASCADE and SET NULL
DROP TABLE IF EXISTS Demo_Child_SetNull;
DROP TABLE IF EXISTS Demo_Child_Cascade;
DROP TABLE IF EXISTS Demo_Parent_Dept;

CREATE TABLE Demo_Parent_Dept (
    Dept_ID   INT         PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Demo_Child_Cascade (
    Task_ID   INT         PRIMARY KEY,
    Task_Name VARCHAR(50) NOT NULL,
    Dept_ID   INT         NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES Demo_Parent_Dept(Dept_ID)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Demo_Child_SetNull (
    Emp_ID    INT         PRIMARY KEY,
    Emp_Name  VARCHAR(50) NOT NULL,
    Dept_ID   INT         NULL,
    FOREIGN KEY (Dept_ID) REFERENCES Demo_Parent_Dept(Dept_ID)
        ON DELETE SET NULL
) ENGINE=InnoDB;

INSERT INTO Demo_Parent_Dept VALUES (10, 'R&D'), (20, 'QA');
INSERT INTO Demo_Child_Cascade VALUES (1, 'Prototype', 10), (2, 'Regression', 20);
INSERT INTO Demo_Child_SetNull VALUES (100, 'Kiran', 10), (101, 'Sita', 20);

-- Delete Dept 10 to trigger CASCADE and SET NULL
DELETE FROM Demo_Parent_Dept WHERE Dept_ID = 10;

SELECT * FROM Demo_Child_Cascade;
SELECT * FROM Demo_Child_SetNull;

-- Clean up demo tables
DROP TABLE Demo_Child_SetNull;
DROP TABLE Demo_Child_Cascade;
DROP TABLE Demo_Parent_Dept;

-- Foreign key error example (Department_ID 999 does not exist)
-- INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City)
-- VALUES (99, 'TestUser', 999, 42000.00, 'Hyderabad');

-- Verify Employee table constraints
SHOW CREATE TABLE Employee;
