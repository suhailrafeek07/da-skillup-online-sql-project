-- Project title - Employee Workforce Management & Analysis using SQL
CREATE DATABASE EmployeeWFMAnalysis;
USE EmployeeWFMAnalysis;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    experience_years DECIMAL(4,1),
    location VARCHAR(50)
);
INSERT INTO employees VALUES 
(1, 'Amit Sharma', 28, 'Male', 'IT', 'Software Engineer', 75000, 5.5, 'Mumbai'),
(2, 'Priya Nair', 32, 'Female', 'HR', 'HR Associate', 35000, 8.0, 'Bangalore'),
(3, 'Arjun Verma', 45, 'Male', 'IT', 'Senior Developer', 120000, 15.0, 'Mumbai'),
(4, 'Sana Khan', 24, 'Female', 'Sales', 'Sales Executive', 40000, 2.0, 'Delhi'),
(5, 'Rohan Das', 38, 'Male', 'Finance', 'Finance Analyst', 65000, 11.0, 'Kolkata'),
(6, 'Anjali Gupta', 29, 'Female', 'IT', 'Software Engineer', 85000, 6.0, 'Mumbai'),
(7, 'Vikram Singh', 50, 'Male', 'Operations', 'Operations Manager', 110000, 20.0, 'Pune'),
(8, 'Aditi Rao', 26, 'Female', 'HR', 'HR Associate', 38000, 3.5, 'Bangalore'),
(9, 'Karan Malhotra', 42, 'Male', 'Sales', 'Sales Executive', 52000, 14.0, 'Delhi'),
(10, 'Meera Joshi', 31, 'Female', 'Finance', 'Finance Analyst', 72000, 9.0, 'Kolkata'),
(11, 'Aravind Swamy', 35, 'Male', 'IT', 'Senior Developer', 135000, 12.0, 'Mumbai'),
(12, 'Sneha Patil', 23, 'Female', 'Operations', 'Operations Manager', 95000, 1.5, 'Pune'),
(13, 'Alok Mishra', 44, 'Male', 'Sales', 'Sales Executive', 48000, 16.0, 'Mumbai'),
(14, 'Ritu Verma', 27, 'Female', 'IT', 'Software Engineer', 60000, 4.0, 'Bangalore'),
(15, 'Abhishek Jha', 52, 'Male', 'Finance', 'Finance Analyst', 78000, 22.0, 'Delhi');

-- 1.	Retrieve all employee details.
SELECT * FROM employees;

-- 2.Find employees who work in the IT department.
select * From employees where department='IT';

-- 3.Show employees with salary greater than 60,000.
SELECT * FROM employees WHERE salary > 60000;

-- 4.Get distinct department names.
SELECT DISTINCT department FROM employees;

-- 5.Find employees from Mumbai location.
select * FROM employees where location='Mumbai';

-- 6.Sort employees by salary in descending order.
SELECT * FROM employees ORDER BY salary DESC;

-- 7.Show employees whose name starts with ‘A’.
SELECT * FROM employees WHERE full_name LIKE 'A%';

-- 8.Find the average salary of each department.
SELECT department, AVG(salary) AS average_salary 
FROM employees 
GROUP BY department;

-- 9.Find the department with the highest number of employees.
SELECT department, COUNT(*) AS total_employees 
FROM employees 
GROUP BY department 
ORDER BY total_employees DESC 
LIMIT 1;

-- 10.Show total salary paid per department.
SELECT department, SUM(salary) AS total_payroll 
FROM employees 
GROUP BY department;

-- 11.List the minimum and maximum salary in the IT department.
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary 
FROM employees 
WHERE department = 'IT';

-- 12.Find employees with more than 10 years of experience.
select * FROM employees where experience_years >10; 

-- 13.Categorize employees as Junior/Mid/Senior level using CASE based on age.
SELECT full_name, age,
CASE 
    WHEN age BETWEEN 22 AND 30 THEN 'Junior'
    WHEN age BETWEEN 31 AND 40 THEN 'Mid-Level'
    WHEN age BETWEEN 41 AND 55 THEN 'Senior'
    ELSE 'Other'
END AS age_category
FROM employees;

-- 14.Display salary range category based on designation.
SELECT designation,
CASE 
    WHEN designation = 'HR Associate' THEN '25,000 – 40,000'
    WHEN designation = 'Software Engineer' THEN '50,000 – 90,000'
    WHEN designation = 'Senior Developer' THEN '90,000 – 140,000'
    WHEN designation = 'Sales Executive' THEN '30,000 – 55,000'
    WHEN designation = 'Finance Analyst' THEN '45,000 – 80,000'
    WHEN designation = 'Operations Manager' THEN '80,000 – 120,000'
END AS expected_range
FROM employees;

-- 15.Retrieve employees where salary is between 50,000 and 1,00,000.
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 100000;

-- 16.Find all female employees in the Sales department.
select	* FROM employees where gender='Female' AND Department='Sales' ;

-- 17.Retrieve employees whose experience is between 2 and 8 years.
SELECT * FROM employees WHERE experience_years BETWEEN 2 AND 8;

-- 18.Create a self join to compare employees with higher salary vs lower salary.
SELECT a.full_name AS Higher_Earner, a.salary, b.full_name AS Lower_Earner, b.salary
FROM employees a
JOIN employees b ON a.salary > b.salary;

-- 19.Create a view high_salary_employees showing employees who earn more than 80,000.
CREATE VIEW high_salary_employees AS 
SELECT * FROM employees WHERE salary > 80000;

-- 20.Query the view to list employees with more than 5 years experience.
SELECT * FROM high_salary_employees WHERE experience_years > 5;

-- 21.	Rank employees by salary (highest to lowest).
SELECT full_name, salary, RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- 22.Display each employee’s salary along with department-wise average salary.
SELECT full_name, department, salary,
AVG(salary) OVER (PARTITION BY department) AS dept_avg_salary
FROM employees;

-- 23. Calculate dense_rank of employees based on experience per department
SELECT full_name, department, experience_years,
DENSE_RANK() OVER (PARTITION BY department ORDER BY experience_years DESC) AS exp_rank
FROM employees;