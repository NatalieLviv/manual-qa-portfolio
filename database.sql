-- SQL Database Testing — Data Validation & CRUD Operations
-- Database: SQLite
-- Purpose: practice data retrieval, aggregation, duplicate detection,
-- subqueries, and CRUD operations on sample data.
--
-- Run this script in a NEW / clean SQLite database.
-- The DROP TABLE statements below reset only these sample tables.

PRAGMA foreign_keys = ON;

-- =========================================================
-- 1. CREATE TABLES AND INSERT SAMPLE DATA
-- =========================================================

DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    id INTEGER,
    name TEXT,
    department TEXT,
    salary INTEGER
);

INSERT INTO employees (id, name, department, salary) VALUES
(1, 'Anna', 'QA', 1200),
(2, 'John', 'HR', 1000),
(3, 'Maria', 'QA', 1500),
(4, 'Alex', 'IT', 1800),
(5, 'Kate', 'QA', 1300),
(6, 'Tom', 'QA', 900),
(7, 'Mike', 'HR', 1100),
(8, 'Megan', 'IT', 1600),
(9, 'Andie', 'IT', 1300),
(10, 'Nata', 'HR', 850);

CREATE TABLE users (
    id INTEGER,
    name TEXT,
    email TEXT,
    phone TEXT
);

INSERT INTO users (id, name, email, phone) VALUES
(1, 'Anna', 'anna@gmail.com', '0501111111'),
(2, 'John', 'john@gmail.com', '0672222222'),
(3, 'Anna', 'anna@gmail.com', '0501111111'),
(4, 'Kate', 'kate@gmail.com', '0633333333'),
(5, 'John', 'john@gmail.com', '0672222222'),
(6, 'Maria', 'maria@gmail.com', '0994444444'),
(7, 'Alex', 'alex@gmail.com', '0505555555'),
(8, 'Alex', 'alex.work@gmail.com', '0505555555');

-- =========================================================
-- 2. BASIC DATA RETRIEVAL AND FILTERING
-- =========================================================

SELECT * FROM employees;

SELECT *
FROM employees
WHERE department = 'QA';

SELECT *
FROM employees
ORDER BY salary DESC;

-- =========================================================
-- 3. DATA AGGREGATION
-- =========================================================

-- Count employees in each department.
SELECT
    department,
    COUNT(*) AS employees_count
FROM employees
GROUP BY department;

-- Calculate count, total salary, and average salary per department.
SELECT
    department,
    COUNT(*) AS employees_count,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- Show only departments with more than two employees.
SELECT
    department,
    COUNT(*) AS employees_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

-- =========================================================
-- 4. SUBQUERIES
-- =========================================================

-- Find employees earning more than the overall average salary.
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Find employee(s) with the highest salary.
SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

-- =========================================================
-- 5. DUPLICATE DATA DETECTION
-- =========================================================

-- Find email addresses that occur more than once.
SELECT
    email,
    COUNT(*) AS email_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- Find phone numbers that occur more than once.
SELECT
    phone,
    COUNT(*) AS phone_count
FROM users
GROUP BY phone
HAVING COUNT(*) > 1;

-- Find repeated combinations of name and phone.
SELECT
    name,
    phone,
    COUNT(*) AS duplicates_count
FROM users
GROUP BY name, phone
HAVING COUNT(*) > 1;

-- =========================================================
-- 6. CRUD OPERATIONS
-- =========================================================

-- CREATE: add a sample user.
-- Run this INSERT statement only once per clean database.
INSERT INTO users (id, name, email, phone)
VALUES (9, 'Olivia', 'olivia@gmail.com', '0677777777');

-- READ: verify that Olivia was added.
SELECT *
FROM users
WHERE email = 'olivia@gmail.com';

-- UPDATE: change Kate's phone number.
UPDATE users
SET phone = '0998888888'
WHERE email = 'kate@gmail.com';

-- READ: verify that Kate's phone number was updated.
SELECT *
FROM users
WHERE email = 'kate@gmail.com';

-- DELETE: remove Kate's record.
DELETE FROM users
WHERE email = 'kate@gmail.com';

-- READ: verify that Kate's record was deleted (expected: 0 rows).
SELECT *
FROM users
WHERE email = 'kate@gmail.com';

-- =========================================================
-- 7. OPTIONAL DATA INTEGRITY NOTE
-- =========================================================
-- The sample tables intentionally do not define id as a PRIMARY KEY
-- or email/phone as UNIQUE. This allows duplicate values to be
-- inserted during practice and demonstrates why constraints matter.
-- In a production database, primary keys and appropriate UNIQUE
-- constraints should be considered based on business requirements.
