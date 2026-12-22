-- NULL Functions project
-- Question 1
ALTER TABLE employees ADD COLUMN salary STRING;
INSERT INTO employees VALUES
('1','Alice','HR','5000'),('2','Bob','IT',NULL),
('3','Charlie',NULL,'7000'),('4','Dana','Finance',NULL);
SELECT * FROM employees;
-- 1.1
SELECT employee_id, employee_name, department, salary,
CASE WHEN salary IS NULL THEN 0 ELSE salary END AS salary_with_default FROM employees;
-- 1.2
SELECT employee_id, employee_name,
CASE WHEN department IS NULL THEN 'Not Assigned' ELSE department END AS department_name FROM employees;
-- Question 2
CREATE OR REPLACE TABLE orders (order_id STRING, customer_id STRING, delivery_date DATE);
INSERT INTO orders VALUES ('101','201',DATE'2024-12-01'),('102','202',NULL),('103',NULL,DATE'2024-12-03');
SELECT * FROM orders;
-- 2.1
SELECT order_id, customer_id FROM orders WHERE customer_id IS NULL;
-- 2.2
SELECT order_id, customer_id, CASE WHEN delivery_date IS NULL THEN 'Pending' ELSE CAST(delivery_date AS STRING) END AS delivery_status FROM orders;
-- Question 3
CREATE OR REPLACE TABLE students (student_id STRING, name STRING, grade STRING);
INSERT INTO students VALUES ('1','Ethan','85'),('2','Maya',NULL),('3','Olivia','90');
SELECT * FROM students;
-- 3.1
SELECT student_id, name, CASE WHEN grade IS NULL THEN 0 ELSE grade END AS final_grade FROM students;
-- 3.2
SELECT COUNT(grade) AS not_graded_count FROM students;
-- Question 4
CREATE OR REPLACE TABLE products (product_id STRING, name STRING, price STRING, discount STRING);
INSERT INTO products VALUES ('501','Keyboard','25',NULL),('502','Mouse','15','5'),('503','Monitor','100',NULL);
SELECT * FROM products;
-- 4.1
SELECT product_id, name, price, discount, CASE WHEN discount IS NULL THEN 0 ELSE discount END AS final_price FROM products;
-- Question 5
CREATE OR REPLACE TABLE customers (customer_id STRING, name STRING, email STRING);
INSERT INTO customers VALUES ('1','Linda',NULL),('2','Joseph','joseph@mail.com'),('3','Nia',NULL);
SELECT * FROM customers;
-- 5.1
SELECT COUNT(*) AS missing_email_count FROM customers WHERE email IS NULL;
-- 5.2
SELECT customer_id, name, CASE WHEN email IS NULL THEN 'No Email' ELSE email END AS email_display FROM customers;
-- Question 6
CREATE OR REPLACE TABLE payments (payment_id STRING, method STRING, status STRING);
INSERT INTO payments VALUES ('301','Credit',NULL),('302','Paypal','Success'),('303',NULL,'Failed');
SELECT * FROM payments;
-- 6.1
SELECT payment_id, CASE WHEN method IS NULL THEN 'Unknown' ELSE method END AS method_display, status FROM payments;
-- Question 7
CREATE OR REPLACE TABLE inventory (item_id STRING, item_name STRING, quantity STRING);
INSERT INTO inventory VALUES ('1','Pen',NULL),('2','Notebook','150'),('3','Eraser',NULL);
SELECT * FROM inventory;
-- 7.1
SELECT item_id, item_name, CASE WHEN quantity IS NULL THEN 0 ELSE quantity END AS quantity_checked FROM inventory;
-- Question 8
CREATE OR REPLACE TABLE employees_extra (emp_id STRING, bonus STRING, commission STRING);
INSERT INTO employees_extra VALUES ('1',NULL,'300'),('2','100',NULL),('3',NULL,NULL);
SELECT * FROM employees_extra;
-- 8.1
SELECT emp_id FROM employees_extra WHERE bonus IS NOT NULL OR commission IS NOT NULL;
-- Question 9
CREATE OR REPLACE TABLE classes (class_id STRING, subject STRING, room STRING);
INSERT INTO classes VALUES ('11','Math',NULL),('12','Science','Lab A'),('13','English',NULL);
SELECT * FROM classes;
-- 9.1
SELECT COUNT(*) AS no_room_count FROM classes WHERE room IS NULL;
-- Question 10
CREATE OR REPLACE TABLE attendance (student_id STRING, date DATE, status STRING);
INSERT INTO attendance VALUES ('1',DATE'2025-04-01',NULL),('2',DATE'2025-04-01','Present'),('3',DATE'2025-04-01','Absent');
SELECT * FROM attendance;
-- 10.1
SELECT student_id, date, CASE WHEN status IS NULL THEN 'Not Marked' ELSE status END AS attendance_status FROM attendance;
-- Question 11
CREATE OR REPLACE TABLE bank_accounts (account_id STRING, account_type STRING, balance STRING);
INSERT INTO bank_accounts VALUES ('A1','Savings',NULL),('A2','Current','5000'),('A3',NULL,'2000');
SELECT * FROM bank_accounts;
-- 11.1
SELECT account_id, CASE WHEN account_type IS NULL THEN 'Unknown' ELSE account_type END AS type_display,
CASE WHEN balance IS NULL THEN 0 ELSE balance END AS balance_checked FROM bank_accounts;
-- Question 12
CREATE OR REPLACE TABLE projects (project_id STRING, title STRING, start_date DATE, end_date DATE);
INSERT INTO projects VALUES ('1','Website Revamp',DATE'2025-01-10',NULL),('2','Mobile App',NULL,DATE'2025-06-01'),('3','Data Migration',NULL,NULL);
SELECT * FROM projects;
-- 12.1
SELECT project_id, title, CASE WHEN start_date IS NULL THEN 'TBD' ELSE CAST(start_date AS STRING) END AS start_display FROM projects;
-- Question 13
CREATE OR REPLACE TABLE reviews (review_id STRING, product_id STRING, comment STRING, rating STRING);
INSERT INTO reviews VALUES ('1','501','Great product','4'),('2','502',NULL,NULL),('3','503','Works fine','3');
SELECT * FROM reviews;
-- 13.1
SELECT review_id, product_id, CASE WHEN comment IS NULL THEN 'No Comment' ELSE comment END AS comment_display,
CASE WHEN rating IS NULL THEN 0 ELSE rating END AS rating_display FROM reviews;
-- Question 14
CREATE OR REPLACE TABLE suppliers (supplier_id STRING, name STRING, phone STRING, alt_phone STRING);
INSERT INTO suppliers VALUES ('1','Global Goods',NULL,'123456789'),('2','Best Supplies','987654321',NULL),('3','ValueSource',NULL,NULL);
SELECT * FROM suppliers;
-- 14.1
SELECT supplier_id, name, COALESCE(phone, alt_phone, 'No Contact') AS contact_number FROM suppliers;
-- Question 15
CREATE OR REPLACE TABLE user_settings (user_id STRING, theme STRING, language STRING, timezone STRING);
INSERT INTO user_settings VALUES ('1',NULL,'English',NULL),('2','Dark',NULL,'UTC+1'),('3',NULL,NULL,NULL);
SELECT * FROM user_settings;
-- 15.1
SELECT user_id, CASE WHEN theme IS NULL THEN 'Light' ELSE theme END AS theme_set,
CASE WHEN language IS NULL THEN 'English' ELSE language END AS language_set,
CASE WHEN timezone IS NULL THEN 'UTC' ELSE timezone END AS timezone_set FROM user_settings;
-- Question 16
CREATE TABLE maintenance (record_id STRING, machine_id STRING, issue STRING, technician STRING);
INSERT INTO maintenance VALUES ('1','M101','Overheating',NULL),('2','M102',NULL,NULL),('3','M103','Jammed','Alex');
SELECT * FROM maintenance;
-- 16.1
SELECT record_id, machine_id, CASE WHEN issue IS NULL THEN 'Unknown Issue' ELSE issue END AS issue_log,
CASE WHEN technician IS NULL THEN 'Not Assigned' ELSE technician END AS technician_name FROM maintenance;
