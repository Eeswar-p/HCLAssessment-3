USE hcl;

-- 1. Department Table
CREATE TABLE Department (
    Department_ID   INT          NOT NULL,
    Department_Name VARCHAR(50)  NOT NULL,
    CONSTRAINT pk_department PRIMARY KEY (Department_ID),
    CONSTRAINT uq_department_name UNIQUE (Department_Name)
) ENGINE=InnoDB;

-- 2. Employee table
CREATE TABLE Employee (
    Employee_ID   INT            NOT NULL,
    Employee_Name VARCHAR(100)   NOT NULL,
    Department_ID INT            NULL,
    Salary        DECIMAL(10, 2) NOT NULL,
    City          VARCHAR(50)    NOT NULL,
    CONSTRAINT pk_employee PRIMARY KEY (Employee_ID),
    CONSTRAINT chk_employee_salary CHECK (Salary > 0),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- 3. Project Table
CREATE TABLE Project (
    Project_ID    INT            NOT NULL,
    Project_Name  VARCHAR(100)   NOT NULL,
    Department_ID INT            NOT NULL,
    Budget        DECIMAL(12, 2) NOT NULL,
    CONSTRAINT pk_project PRIMARY KEY (Project_ID),
    CONSTRAINT chk_project_budget CHECK (Budget > 0),
    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. Account table
CREATE TABLE Account (
    Account_ID     CHAR(1)        NOT NULL,
    Account_Holder VARCHAR(50)    NOT NULL,
    Balance        DECIMAL(12, 2) NOT NULL,
    CONSTRAINT pk_account PRIMARY KEY (Account_ID),
    CONSTRAINT chk_account_balance CHECK (Balance >= 0)
) ENGINE=InnoDB;

-- Verify tables
SHOW TABLES;
DESCRIBE Department;
DESCRIBE Employee;
DESCRIBE Project;
DESCRIBE Account;
