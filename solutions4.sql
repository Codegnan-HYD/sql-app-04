USE codegnan_jfs_mazhar;

-- Exercises – Part 1-- 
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
    salary DECIMAL(10 , 2 ),
    department CHAR(50),
    joining_date DATE
);
 CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(10 , 2 ),
    stock INT,
    category CHAR(50)
);

ALTER TABLE students
MODIFY name CHAR(50) NOT NULL;

ALTER TABLE students
MODIFY email CHAR(100) NOT NULL;

ALTER TABLE employees
MODIFY department CHAR(50) NOT NULL;

ALTER TABLE products
MODIFY product_name CHAR(50) NOT NULL;

ALTER TABLE products
MODIFY price DECIMAL(10,2) NOT NULL;

ALTER TABLE students
MODIFY city CHAR(50) NOT NULL,
MODIFY course CHAR(50) NOT NULL;

ALTER TABLE students
ADD CONSTRAINT uk_students_email UNIQUE(email);

ALTER TABLE employees
ADD CONSTRAINT uk_emp_id UNIQUE(emp_id);

ALTER TABLE products
ADD CONSTRAINT uk_product_name UNIQUE(product_name);

ALTER TABLE employees
ADD CONSTRAINT uk_emp_name_department UNIQUE(emp_name, department);

ALTER TABLE students
ADD CONSTRAINT uk_student_name_email UNIQUE(name, email);

ALTER TABLE products
ADD CONSTRAINT uk_product_category_name UNIQUE(product_name, category);

ALTER TABLE students
ALTER city SET DEFAULT 'Hyderabad';

ALTER TABLE employees
ALTER department SET DEFAULT 'General';

ALTER TABLE products
ALTER stock SET DEFAULT 0;

ALTER TABLE students
ALTER course SET DEFAULT 'Java';

ALTER TABLE employees
ALTER joining_date SET DEFAULT (CURRENT_DATE);

ALTER TABLE products
ALTER category SET DEFAULT 'Miscellaneous';

ALTER TABLE students
ADD CONSTRAINT chk_student_age CHECK(age >= 18);

ALTER TABLE employees
ADD CONSTRAINT chk_employee_salary CHECK(salary > 10000);

ALTER TABLE products
ADD CONSTRAINT chk_product_price CHECK(price > 0);

ALTER TABLE products
ADD CONSTRAINT chk_product_stock_non_negative CHECK(stock >= 0);

ALTER TABLE students
ADD CONSTRAINT chk_student_age_range CHECK(age BETWEEN 18 AND 60);

ALTER TABLE employees
ADD CONSTRAINT chk_salary_range CHECK(salary BETWEEN 10000 AND 200000);

ALTER TABLE products
ADD CONSTRAINT chk_stock_range CHECK(stock BETWEEN 0 AND 1000);




-- Exercises – Part 2 --  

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


ALTER TABLE students
MODIFY name CHAR(50);

ALTER TABLE students
MODIFY city CHAR(100);

ALTER TABLE students
MODIFY age TINYINT;

ALTER TABLE employees
MODIFY salary DECIMAL(10,2);

ALTER TABLE employees
MODIFY department CHAR(60);

ALTER TABLE products
MODIFY product_name CHAR(100);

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
ADD COLUMN expiry_date DATE AFTER manufacturing_date;
