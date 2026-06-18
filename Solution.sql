use Student;
create database student;
drop table students;
CREATE TABLE students (
    student_id INT,
    name CHAR(50),
    email CHAR(100),
    age INT,
    city CHAR(50),
    course CHAR(50)
);

INSERT INTO students VALUES
(1,'Chandu','chandu@gmail.com',20,'Guntur','CSE'),
(2,'Sai','sai@gmail.com',21,'Chennai','ECE'),
(3,'Venkat','venkat@gmail.com',22,'Ongole','CSE'),
(4,'Karthik','karthik@gmail.com',19,'Hyderabad','IT'),
(5,'Priya','priya@gmail.com',23,'Vijayawada','EEE');
select * from students;

CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(50),
    salary DECIMAL(10,2),
    department CHAR(50),
    joining_date DATE
);

INSERT INTO employees VALUES
(101,'Ravi',25000,'HR','2024-01-10'),
(102,'Suresh',35000,'IT','2023-05-15'),
(103,'Mahesh',45000,'Finance','2022-11-20'),
(104,'Anil',30000,'Marketing','2024-03-01'),
(105,'Deepak',50000,'Admin','2021-07-25');


CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(50),
    salary DECIMAL(10,2),
    department CHAR(50),
    joining_date DATE
);

INSERT INTO employees VALUES
(101,'Ravi',25000,'HR','2024-01-10'),
(102,'Suresh',35000,'IT','2023-05-15'),
(103,'Mahesh',45000,'Finance','2022-11-20'),
(104,'Anil',30000,'Marketing','2024-03-01'),
(105,'Deepak',50000,'Admin','2021-07-25');

CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(10,2),
    stock INT,
    category CHAR(50)
);

INSERT INTO products VALUES
(1,'Laptop',55000,50,'Electronics'),
(2,'Mobile',25000,100,'Electronics'),
(3,'Keyboard',800,200,'Accessories'),
(4,'Mouse',500,150,'Accessories'),
(5,'Printer',12000,25,'Office');



ALTER TABLE students MODIFY name CHAR(50) NOT NULL;
ALTER TABLE students MODIFY email CHAR(100) NOT NULL;
ALTER TABLE employees MODIFY department CHAR(50) NOT NULL;
ALTER TABLE products MODIFY product_name CHAR(50) NOT NULL;
ALTER TABLE products MODIFY price DECIMAL(10,2) NOT NULL;
ALTER TABLE students MODIFY city CHAR(50) NOT NULL, MODIFY course CHAR(50) NOT NULL;
ALTER TABLE students ADD CONSTRAINT uk_student_email UNIQUE(email);
ALTER TABLE employees ADD CONSTRAINT uk_emp_id UNIQUE(emp_id);
ALTER TABLE products ADD CONSTRAINT uk_product_name UNIQUE(product_name);
ALTER TABLE employees ADD CONSTRAINT uk_emp_name_dept UNIQUE(emp_name, department);

ALTER TABLE products ADD CONSTRAINT uk_product_category_name UNIQUE(product_name, category);
ALTER TABLE students MODIFY city CHAR(50) DEFAULT 'Hyderabad';
ALTER TABLE employees MODIFY department CHAR(50) DEFAULT 'General';
ALTER TABLE products MODIFY stock INT DEFAULT 0;
ALTER TABLE students MODIFY course CHAR(50) DEFAULT 'Java';

ALTER TABLE employees MODIFY joining_date DATE DEFAULT (CURRENT_DATE);
ALTER TABLE products MODIFY category CHAR(50) DEFAULT 'Miscellaneous';
ALTER TABLE students ADD CONSTRAINT chk_student_age CHECK(age >= 18);
ALTER TABLE employees ADD CONSTRAINT chk_salary CHECK(salary > 10000);
ALTER TABLE products ADD CONSTRAINT chk_price CHECK(price > 0);
ALTER TABLE products ADD CONSTRAINT chk_stock_non_negative CHECK(stock >= 0);
ALTER TABLE products ADD CONSTRAINT chk_stock_non_negative CHECK(stock >= 0);

ALTER TABLE students ADD CONSTRAINT chk_age_range CHECK(age BETWEEN 18 AND 60);
ALTER TABLE employees ADD CONSTRAINT chk_salary_range CHECK(salary BETWEEN 10000 AND 200000);
ALTER TABLE products ADD CONSTRAINT chk_stock_range CHECK(stock BETWEEN 0 AND 1000);
DROP table  students;


CREATE TABLE students (
    student_id INT,
    name CHAR(30),
    age INT,
    city CHAR(30)
);
INSERT INTO students VALUES
(1,'Chandu',20,'Guntur'),
(2,'Sai',21,'Chennai'),
(3,'Venkat',22,'Ongole'),
(4,'Karthik',19,'Hyderabad'),
(5,'Priya',23,'Vijayawada');

DROP table employees;
CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(40),
    salary DECIMAL(8,2),
    department CHAR(30)
);
INSERT INTO employees VALUES
(101,'Ravi',25000,'HR'),
(102,'Suresh',35000,'IT'),
(103,'Mahesh',45000,'Finance'),
(104,'Anil',30000,'Marketing'),
(105,'Deepak',50000,'Admin');
DROP table products;
CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(8,2),
    stock INT
);
INSERT INTO products VALUES
(1,'Laptop',55000,50),
(2,'Mobile',25000,100),
(3,'Keyboard',800,200),
(4,'Mouse',500,150),
(5,'Printer',12000,25);

ALTER TABLE students
MODIFY name CHAR(50);


ALTER TABLE students
MODIFY city CHAR(100);

ALTER TABLE students
MODIFY city CHAR(100);

ALTER TABLE employees
MODIFY salary DECIMAL(10,2);

ALTER TABLE employees
MODIFY salary DECIMAL(10,2);

ALTER TABLE products
MODIFY product_name CHAR(100);

ALTER TABLE products
MODIFY stock SMALLINT;

ALTER TABLE products
MODIFY stock SMALLINT;

ALTER TABLE products
MODIFY price DECIMAL(12,2);

ALTER TABLE employees
MODIFY emp_name CHAR(80);

ALTER TABLE students
MODIFY name VARCHAR(75);


ALTER TABLE students
RENAME COLUMN name TO student_name;



ALTER TABLE students
RENAME COLUMN city TO location;

ALTER TABLE employees
RENAME COLUMN emp_name TO employee_name;


ALTER TABLE employees
RENAME COLUMN salary TO monthly_salary;

ALTER TABLE employees
RENAME COLUMN department TO dept_name;

ALTER TABLE products
RENAME COLUMN product_name TO item_name;


ALTER TABLE products
RENAME COLUMN stock TO quantity;



ALTER TABLE products
RENAME COLUMN price TO unit_price;



ALTER TABLE students
ADD COLUMN email VARCHAR(100);



ALTER TABLE students
ADD COLUMN phone VARCHAR(15);


ALTER TABLE employees
ADD COLUMN joining_date DATE;


ALTER TABLE employees
ADD COLUMN bonus DECIMAL(8,2);

ALTER TABLE products
ADD COLUMN category VARCHAR(50);


ALTER TABLE products
ADD COLUMN manufacturing_date DATE;

ALTER TABLE products
ADD COLUMN expiry_date DATE
AFTER manufacturing_date;











