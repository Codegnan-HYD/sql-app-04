
----------------- PART 1

CREATE TABLE students (
    student_id INT,
    name CHAR(50),
    email CHAR(100),
    age INT,
    city CHAR(50),
    course CHAR(50)
);

CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(50),
    salary DECIMAL(10,2),
    department CHAR(50),
    joining_date DATE
);

CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(10,2),
    stock INT,
    category CHAR(50)
);
-- 1. Make the name column in the students table mandatory.

-- 1
ALTER TABLE students MODIFY name CHAR(50) NOT NULL;
-- 2
ALTER TABLE studenmts MODIFY email CHAR(100) NOT NULL;
-- 3
ALTER TABLE employees MODIFY department CHAR(50) NOT NULL;
-- 4
ALTER TABLE products MODIFY product_name CHAR(50) NOT NULL;
-- 5
ALTER TABLE products MODIFY price DECIMAL(10,2) NOT NULL;
-- 6
ALTER TABLE students MODIFY city CHAR(50) NOT NULL, MODIFY course CHAR(50) NOT NULL;
-- 7
ALTER TABLE students MODIFY email CHAR(100) UNIQUE;
-- 8 
 ALTER TABLE employees MODIFY emp_id INT UNIQUE;
 -- 9
 ALTER TABLE products MODIFY product_name CHAR(50) UNIQUE;
 -- 10
 ALTER TABLE employees MODIFY emp_name CHAR(50) UNIQUE;
 -- 11
 ALTER TABLE students MODIFY name CHAR(50) UNIQUE, MODIFY email CHAR(100) UNIQUE;
 -- 12
 ALTER TABLE products ADD CONSTRAINT uk_product_category_name UNIQUE (product_name, category); 
 -- 13
 ALTER	TABLE students MODIFY city CHAR(50) DEFAULT 'Hyderabad';
 -- 14
 ALTER	TABLE employees MODIFY department CHAR(50) DEFAULT 'General';
 -- 15
 ALTER	TABLE products MODIFY stock INT DEFAULT 0;
-- 16
 ALTER	TABLE students MODIFY course CHAR(50) DEFAULT 'JAVA';
 -- 17
 ALTER	TABLE employees MODIFY joining_date DATE DEFAULT (curdate());
 -- 18
 ALTER	TABLE products MODIFY category CHAR(50) DEFAULT 'Miscellaneous';
 -- 19
 ALTER	TABLE students MODIFY age INT CHECK (age >= 18);
 -- 20
 ALTER	TABLE employees MODIFY salary DECIMAL(10,2) CHECK (salary > 1000);
 -- 21
 ALTER	TABLE products MODIFY price DECIMAL(10,2) CHECK (price > 0);
 -- 22
 ALTER	TABLE products MODIFY stock INT CHECK (stock >= 0);
 -- 23
 ALTER	TABLE students MODIFY age INT CHECK (age >= 18 AND age <=60);
 -- 24
 ALTER	TABLE employees MODIFY salary DECIMAL(10,2) CHECK (salary > 10000  AND salary <= 200000);
 -- 25
 ALTER	TABLE products MODIFY stock INT CHECK (stock >= 0 AND stock <= 1000);
 
 
----------------- PART 2

DROP TABLE students;
DROP TABLE employees;
DROP TABLE products;


 CREATE TABLE students (
    student_id INT,
    name CHAR(30),
    age INT,
    city CHAR(30)
);

CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(40),
    salary DECIMAL(8,2),
    department CHAR(30)
);

CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(8,2),
    stock INT
);


-- 26
ALTER TABLE students MODIFY name CHAR(50);
-- 27
ALTER TABLE students MODIFY city CHAR(100);
-- 28
ALTER TABLE students MODIFY age TINYINT;
-- 29
ALTER TABLE employees MODIFY salary DECIMAL(10,2);
-- 30
ALTER TABLE employees MODIFY department CHAR(60);
-- 31
ALTER TABLE products MODIFY product_name CHAR(100);
-- 32
ALTER TABLE products MODIFY stock  SMALLINT;
-- 33
ALTER TABLE products MODIFY price DECIMAL(12,2);
-- 34
ALTER TABLE employees MODIFY emp_name CHAR(80);
-- 35 
ALTER TABLE students MODIFY name VARCHAR(75);
-- 36
ALTER TABLE students RENAME	COLUMN name TO student_name;
-- 37
ALTER TABLE students RENAME COLUMN city  TO location;
-- 38
ALTER TABLE employees RENAME COLUMN emp_name  TO employee_name;
-- 39
ALTER TABLE employees RENAME COLUMN salary  TO monthly_salary;
-- 40
ALTER TABLE employees RENAME COLUMN department  TO dept_name;
-- 41
ALTER TABLE products  RENAME COLUMN product_name  TO item_name;
-- 42
ALTER TABLE products RENAME COLUMN stock  TO quantity;
-- 43
ALTER TABLE products RENAME	COLUMN price  TO unit_price;
-- 44
ALTER TABLE students ADD COLUMN email VARCHAR(100);
-- 45
ALTER TABLE students ADD COLUMN phone VARCHAR(15);
-- 46
ALTER TABLE employees ADD COLUMN joining_date DATE;
-- 47
ALTER TABLE employees ADD COLUMN bonus  DECIMAL(8, 2);
-- 48
ALTER TABLE products ADD COLUMN category  VARCHAR(50);
-- 49
ALTER TABLE products ADD COLUMN manufacturing_date DATE;
-- 50
ALTER TABLE products ADD COLUMN expiry_date  DATE AFTER manufacturing_date;




 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 