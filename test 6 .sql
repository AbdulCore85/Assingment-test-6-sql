CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments
(department_id, department_name, location)
VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees
(employee_id, employee_name, department_id, salary, manager_id)
VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from employees;
select * from departments;
-- (1)
select 
     e.employee_name,
     d.department_name
from  employees e
inner join departments d
on e.department_id = d.department_id;

-- (2)
SELECT
    e.employee_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

-- (3)
SELECT
    d.department_name,
    e.employee_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id;

-- (4)
SELECT
    employee_name,
    department_id
FROM employees
WHERE department_id IS NULL;

-- (5)
SELECT
    d.department_name
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- (6)
SELECT
    e.employee_name,
    d.department_name,
    d.location
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.location = 'Noida';

-- (7)
SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'IT'
AND e.salary > 55000;

-- (8)
SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.salary DESC;

-- (9)
SELECT
    e.employee_name,
    d.department_name
FROM employees e
CROSS JOIN departments d;

-- (10)
SELECT 
    e.employee_name, d.department_name
FROM
    employees e
        LEFT JOIN
    departments d ON e.department_id = d.department_id 
UNION SELECT 
    e.employee_name, d.department_name
FROM
    employees e
        RIGHT JOIN
    departments d ON e.department_id = d.department_id;

-- (11)
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- (12)
SELECT
    d.department_name,
    COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- (13)
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) >= 2;

-- (14)
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- (15)
SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN (
    SELECT
        department_id,
        MAX(salary) AS max_salary
    FROM employees
    WHERE department_id IS NOT NULL
    GROUP BY department_id
) m
ON e.department_id = m.department_id
AND e.salary = m.max_salary;

-- (16)
SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);
-- (17)
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- (18)
SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2,
    e1.department_id
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;

-- (19)
SELECT
    d.department_name,
    e.employee_name,
    e.salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
AND e.salary > 50000;

-- (20)
SELECT
    m.employee_name AS manager_name,
    COUNT(e.employee_id) AS total_employees
FROM employees m
INNER JOIN employees e
ON m.employee_id = e.manager_id
GROUP BY m.employee_id, m.employee_name
HAVING COUNT(e.employee_id) >= 2;
