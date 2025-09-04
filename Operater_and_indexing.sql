CREATE DATABASE company;
USE company;

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(30)
);

INSERT INTO employee (emp_id, name, department, salary, age, gender, city) VALUES
(1, 'Amit Sharma', 'IT', 60000, 28, 'Male', 'Delhi'),
(2, 'Riya Verma', 'HR', 45000, 32, 'Female', 'Mumbai'),
(3, 'Suresh Kumar', 'Finance', 38000, 29, 'Male', 'Delhi'),
(4, 'Anjali Singh', 'Sales', 52000, 24, 'Female', 'Pune'),
(5, 'Rohan Gupta', 'IT', 72000, 35, 'Male', 'Chennai'),
(6, 'Sneha Mehta', 'Finance', 41000, 31, 'Female', 'Delhi'),
(7, 'Arjun Patel', 'Sales', 29000, 23, 'Male', 'Mumbai'),
(8, 'Priya Nair', 'IT', 50000, 27, 'Female', 'Pune'),
(9, 'Karan Joshi', 'HR', 64000, 33, 'Male', 'Delhi'),
(10, 'Neha Reddy', 'Finance', 46000, 26, 'Female', 'Hyderabad');

-- based on operator

 
SELECT * FROM employee
WHERE department = 'IT' AND salary > 50000;

SELECT * FROM employee
WHERE city = 'Mumbai' OR city = 'Delhi';

SELECT * FROM employee
WHERE NOT department = 'HR';

SELECT * FROM employee
WHERE (department = 'Finance' AND salary <= 40000)
   OR (department <> 'Finance' AND salary > 40000);
   
SELECT * FROM employee
WHERE department = 'Sales' AND (salary > 30000 OR age < 25);

SELECT * FROM employee
WHERE city <> 'Pune' AND salary > 35000;

SELECT * FROM employee
WHERE department = 'IT' OR department <> 'Finance';

SELECT * FROM employee
WHERE (gender = 'Male' AND NOT (salary > 60000 AND department = 'HR'))
   OR (gender <> 'Male' AND (salary > 60000 AND department = 'HR'));
   
SELECT * FROM employee
WHERE age > 30 AND (department = 'IT' OR department = 'Finance');

SELECT * FROM employee
WHERE (city <> 'Delhi' AND salary >= 25000)
   OR (city = 'Delhi' AND salary < 25000);
   
   
-- practices based on indexing in sql

SELECT * FROM employee;
SHOW INDEX FROM employee;

CREATE INDEX id_name
ON Employee(name);
EXPLAIN SELECT * FROM employee WHERE name = 'Amit Sharma';


CREATE INDEX idx_dept_salary
ON employee(department, salary);
EXPLAIN SELECT * FROM employee 
WHERE department = 'IT' AND salary > 60000;

CREATE UNIQUE INDEX idx_unique_name
ON employee(name);


DROP INDEX id_name ON employee;
