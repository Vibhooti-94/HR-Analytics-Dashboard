SELECT current_database();

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    department VARCHAR(50),
    role VARCHAR(100),
    joining_date DATE,
    exit_date DATE,
    notice_period_days INT,
    base_salary INT,
    bonus INT,
    deductions INT,
    net_salary INT,
    payroll_status VARCHAR(20)
);

SELECT COUNT(*) FROM employees;

SELECT * FROM employees
LIMIT 10;

SELECT DISTINCT department
FROM employees;

SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
ORDER BY total_employees DESC;

SELECT department,
AVG(net_salary) AS avg_salary
FROM employees
GROUP BY department;

SELECT COUNT(*)
FROM employees
WHERE exit_date IS NOT NULL;

SELECT 
COUNT(exit_date) * 100.0 / COUNT(*) AS attrition_rate
FROM employees;

--highest paying employees

SELECT department,
AVG(net_salary) avg_salary
FROM employees
GROUP BY department
ORDER BY avg_salary DESC;

--payroll pending employees

SELECT payroll_status, COUNT(*)
FROM employees
GROUP BY payroll_status;