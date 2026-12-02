
USE hcl;

-- Inner join employees and departments
SELECT e.Employee_ID,
       e.Employee_Name,
       d.Department_Name
FROM Employee e
INNER JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY e.Employee_ID;

-- Left join all employees
SELECT e.Employee_ID,
       e.Employee_Name,
       e.Department_ID,
       d.Department_Name
FROM Employee e
LEFT JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY e.Employee_ID;

-- Right join all departments
SELECT d.Department_ID,
       d.Department_Name,
       e.Employee_ID,
       e.Employee_Name
FROM Employee e
RIGHT JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY d.Department_ID, e.Employee_ID;

-- Full outer join using UNION
SELECT e.Employee_ID,
       e.Employee_Name,
       d.Department_ID,
       d.Department_Name
FROM Employee e
LEFT JOIN Department d
    ON e.Department_ID = d.Department_ID
UNION
SELECT e.Employee_ID,
       e.Employee_Name,
       d.Department_ID,
       d.Department_Name
FROM Employee e
RIGHT JOIN Department d
    ON e.Department_ID = d.Department_ID
ORDER BY Employee_ID, Department_ID;

-- Employee count per department
SELECT d.Department_ID,
       d.Department_Name,
       COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

-- Average salary per department
SELECT d.Department_ID,
       d.Department_Name,
       ROUND(AVG(e.Salary), 2) AS Average_Salary
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

-- Departments with more than 1 employee
SELECT d.Department_ID,
       d.Department_Name,
       COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
INNER JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1
ORDER BY d.Department_ID;

-- Max and min salary
SELECT MAX(Salary) AS Max_Salary,
       MIN(Salary) AS Min_Salary
FROM Employee;

-- Total salary by department
SELECT d.Department_ID,
       d.Department_Name,
       COALESCE(SUM(e.Salary), 0.00) AS Total_Salary_Expenditure
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

-- Employees earning over 50000 per department
SELECT d.Department_Name,
       COUNT(CASE WHEN e.Salary > 50000 THEN 1 END) AS High_Earner_Count
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;

-- Department summary
SELECT d.Department_ID,
       d.Department_Name,
       COUNT(e.Employee_ID)           AS Employee_Count,
       ROUND(AVG(e.Salary), 2)        AS Average_Salary,
       COALESCE(SUM(e.Salary), 0.00)  AS Total_Salary,
       MAX(e.Salary)                  AS Max_Salary
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY d.Department_ID;
