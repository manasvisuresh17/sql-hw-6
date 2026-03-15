-- Step 1: Create the employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    job_title VARCHAR(100),
    salary DECIMAL(10,2),
    hire_date DATE
);

-- Step 2: Insert sample employee data
INSERT INTO employees (emp_id, first_name, last_name, department, job_title, salary, hire_date) VALUES
(1, 'Harsh', 'Mehta', 'IT', 'Software Engineer', 75000.00, '2021-06-15'),
(2, 'Karan', 'Sharma', 'Finance', 'Accountant', 55000.00, '2020-03-10'),
(3, 'Priya', 'Nair', 'HR', 'HR Manager', 68000.00, '2019-11-01'),
(4, 'Ravi', 'Patel', 'IT', 'System Administrator', 60000.00, '2022-01-20'),
(5, 'Sneha', 'Gupta', 'Marketing', 'Marketing Specialist', 52000.00, '2021-09-05'),
(6, 'Amit', 'Kumar', 'Finance', 'Financial Analyst', 58000.00, '2023-02-14');
SELECT * FROM employees;
SELECT first_name, last_name, department, salary
FROM employees
ORDER BY salary DESC;
SELECT first_name, last_name, job_title, salary
FROM employees
WHERE department = 'IT';
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;
SELECT first_name, last_name, hire_date
FROM employees
WHERE hire_date > '2021-01-01';
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;