USE mydb;

CREATE TABLE student_details (
student_id INT,
student_name CHAR(50),
email CHAR(100),
age INT,
student_city CHAR(50),
course CHAR(50)
);

CREATE TABLE employee_details (
emp_id INT,
emp_name CHAR(50),
salary DECIMAL(10,2),
dept CHAR(50),
joining_date DATE
);

CREATE TABLE product_details (
product_id INT,
product_name CHAR(50),
price DECIMAL(10,2),
stock_qty INT,
category CHAR(50)
);

-- 1
ALTER TABLE student_details MODIFY COLUMN student_name CHAR(50) NOT NULL;

-- 2
ALTER TABLE student_details MODIFY COLUMN email CHAR(100) NOT NULL;

-- 3
ALTER TABLE employee_details MODIFY COLUMN dept CHAR(50) NOT NULL;

-- 4
ALTER TABLE product_details MODIFY COLUMN product_name CHAR(50) NOT NULL;

-- 5
ALTER TABLE product_details MODIFY COLUMN price DECIMAL(10,2) NOT NULL;

-- 6
ALTER TABLE student_details
MODIFY student_city CHAR(50) NOT NULL,
MODIFY course CHAR(50) NOT NULL;

-- 7
ALTER TABLE student_details MODIFY email CHAR(100) UNIQUE;

-- 8
ALTER TABLE employee_details MODIFY emp_id INT UNIQUE;

-- 9
ALTER TABLE product_details MODIFY product_name CHAR(50) UNIQUE;

-- 10
ALTER TABLE employee_details
MODIFY emp_name CHAR(50) UNIQUE,
MODIFY dept CHAR(50) UNIQUE;

-- 11
ALTER TABLE student_details
MODIFY student_name CHAR(50) UNIQUE,
MODIFY email CHAR(100) UNIQUE;

-- 12
ALTER TABLE product_details
ADD CONSTRAINT uk_product_category_name UNIQUE(product_name, category);

-- 13
ALTER TABLE student_details
MODIFY student_city CHAR(50) DEFAULT 'Hyderabad';

-- 14
ALTER TABLE employee_details
MODIFY dept CHAR(50) DEFAULT 'General';

-- 15
ALTER TABLE product_details
MODIFY stock_qty INT DEFAULT 0;

-- 16
ALTER TABLE student_details
MODIFY course CHAR(50) DEFAULT 'JAVA';

-- 17
ALTER TABLE employee_details
MODIFY joining_date DATE DEFAULT (CURDATE());

-- 18
ALTER TABLE product_details
MODIFY category CHAR(50) DEFAULT 'Miscellaneous';

-- 19
ALTER TABLE student_details
MODIFY age INT CHECK(age >= 18);

-- 20
ALTER TABLE employee_details
MODIFY salary DECIMAL(10,2) CHECK(salary >= 1000);

-- 21
ALTER TABLE product_details
MODIFY price DECIMAL(10,2) CHECK(price > 0);

-- 22
ALTER TABLE product_details
MODIFY stock_qty INT CHECK(stock_qty >= 0);

-- 23
ALTER TABLE student_details
MODIFY age INT CHECK(age >= 18 AND age <= 60);

-- 24
ALTER TABLE employee_details
MODIFY salary DECIMAL(10,2)
CHECK(salary >= 10000 AND salary <= 200000);

-- 25
ALTER TABLE product_details
MODIFY stock_qty INT
CHECK(stock_qty >= 0 AND stock_qty <= 1000);

DROP TABLE student_details;
DROP TABLE employee_details;
DROP TABLE product_details;

CREATE TABLE student_details (
student_id INT,
student_name CHAR(30),
age INT,
student_city CHAR(30)
);

CREATE TABLE employee_details (
emp_id INT,
emp_name CHAR(40),
salary DECIMAL(8,2),
dept CHAR(30)
);

CREATE TABLE product_details (
product_id INT,
product_name CHAR(50),
price DECIMAL(8,2),
stock_qty INT
);

-- 26
ALTER TABLE student_details MODIFY student_name CHAR(50);

-- 27
ALTER TABLE student_details MODIFY student_city CHAR(100);

-- 28
ALTER TABLE student_details MODIFY age TINYINT;

-- 29
ALTER TABLE employee_details MODIFY salary DECIMAL(10,2);

-- 30
ALTER TABLE employee_details MODIFY dept CHAR(60);

-- 31
ALTER TABLE product_details MODIFY product_name CHAR(100);

-- 32
ALTER TABLE product_details MODIFY stock_qty SMALLINT;

-- 33
ALTER TABLE product_details MODIFY price DECIMAL(12,2);

-- 34
ALTER TABLE employee_details MODIFY emp_name CHAR(80);

-- 35
ALTER TABLE student_details MODIFY student_name VARCHAR(75);

-- 36
ALTER TABLE student_details RENAME COLUMN student_name TO full_name;

-- 37
ALTER TABLE student_details RENAME COLUMN student_city TO city_name;

-- 38
ALTER TABLE employee_details RENAME COLUMN emp_name TO employee_name;

-- 39
ALTER TABLE employee_details RENAME COLUMN salary TO monthly_salary;

-- 40
ALTER TABLE employee_details RENAME COLUMN dept TO department_name;

-- 41
ALTER TABLE product_details RENAME COLUMN product_name TO item_name;

-- 42
ALTER TABLE product_details RENAME COLUMN stock_qty TO quantity;

-- 43
ALTER TABLE product_details RENAME COLUMN price TO product_price;

-- 44
ALTER TABLE student_details ADD COLUMN email_id VARCHAR(100);

-- 45
ALTER TABLE student_details ADD COLUMN phone_no VARCHAR(15);

-- 46
ALTER TABLE employee_details ADD COLUMN joining_date DATE;

-- 47
ALTER TABLE employee_details ADD COLUMN bonus DECIMAL(10,2);

-- 48
ALTER TABLE product_details ADD COLUMN category VARCHAR(50);

-- 49
ALTER TABLE product_details ADD COLUMN manufacturing_date DATE;

-- 50
ALTER TABLE product_details ADD COLUMN expiry_date DATE AFTER manufacturing_date;
