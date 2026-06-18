

-- STUDENTS TABLE
DROP TABLE students;
CREATE TABLE students ( 
    student_id INT, 
    name CHAR(50), 
    email CHAR(100), 
    age INT, 
    city CHAR(50), 
    course CHAR(50) 
); 

ALTER TABLE students MODIFY name CHAR(50) NOT NULL; 
ALTER TABLE students MODIFY email CHAR(100) NOT NULL; 

ALTER TABLE students MODIFY  course CHAR(50) NOT NULL;
ALTER TABLE students MODIFY    city CHAR(50)NOT NULL;

ALTER TABLE students
ADD CONSTRAINT uk_email UNIQUE(email);


ALTER TABLE students 
MODIFY city CHAR(50) DEFAULT 'Hyderabad';
ALTER TABLE students 
MODIFY category CHAR(50) DEFAULT 'Java';

ALTER TABLE students
ADD CONSTRAINT chk_age CHECK(age>=18);


ALTER TABLE students ADD CONSTRAINT chk_age_range CHECK(age BETWEEN 18 AND 60);

ALTER TABLE students MODIFY age TINYINT;
ALTER TABLE students MODIFY name VARCHAR(75);

ALTER TABLE students RENAME COLUMN name TO student_name;

ALTER TABLE students RENAME COLUMN city TO location;

ALTER TABLE students ADD email VARCHAR(100);

ALTER TABLE students ADD phone VARCHAR(15);


INSERT INTO students
VALUES
(101,'Rahul','rahul@gmail.com',21,'Hyderabad','Java'),
(102,'Priya','priya@gmail.com',22,'Chennai','Python'),
(103,'Amit','amit@gmail.com',20,'Mumbai','SQL');
SELECT * FROM students;



-- Employee table 
CREATE TABLE employees ( 
    emp_id INT, 
    emp_name CHAR(50), 
    salary DECIMAL(10,2), 
    department CHAR(50), 
    joining_date DATE 
);
ALTER TABLE employees MODIFY  department CHAR(50) NOT NULL;

ALTER TABLE employees
ADD CONSTRAINT uk_employee_ID UNIQUE(emp_id );

ALTER TABLE employees
ADD CONSTRAINT uk_emp_name_dept
UNIQUE(emp_name, department);

ALTER TABLE employees
ADD UNIQUE(emp_id);

ALTER TABLE employees 
MODIFY  department CHAR(50) DEFAULT 'General';

ALTER TABLE employees
MODIFY joining_date DATE DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE Employee
ADD CONSTRAINT chk_salary
CHECK (Salary > 10000);

ALTER TABLE employees RENAME COLUMN emp_name TO employee_name;

ALTER TABLE employees RENAME COLUMN salary TO monthly_salary;

ALTER TABLE employees RENAME COLUMN department TO dept_name;

ALTER TABLE employees MODIFY salary DECIMAL(10,2);

ALTER TABLE employees MODIFY department CHAR(60);

ALTER TABLE employees ADD joining_date DATE;

ALTER TABLE employees ADD bonus DECIMAL(8,2);
ALTER TABLE employees ADD CONSTRAINT chk_salary_range CHECK(salary BETWEEN 10000 AND 200000);

 INSERT INTO students VALUES(1,'SNEHITHA',100000,21,'Testing','2026-01-06');
INSERT INTO students VALUES(2,"Varsha",50000,'Debugging','2026-03-09');
INSERT INTO students VALUES(3,"Vasudha",70000," Sale", "2027-03-06");
SELECT * FROM employees;


-- products
CREATE TABLE products ( 
    product_id INT, 
    product_name CHAR(50), 
    price DECIMAL(10,2), 
    stock INT, 
    category CHAR(50) 
); 
INSERT INTO products (product_id, product_name, price, stock, category)
VALUES
(101, 'Laptop', 55000.00, 25, 'Electronics'),
(102, 'Office Chair', 7500.00, 15, 'Furniture'),
(103, 'Water Bottle', 299.00, 100, 'Accessories');
SELECT * FROM products;
ALTER TABLE products MODIFY product_name CHAR(50) NOT NULL;

ALTER TABLE products MODIFY price DECIMAL(10,2) NOT NULL;

ALTER TABLE products
ADD CONSTRAINT uk_product_name  UNIQUE(product_name );

ALTER TABLE products 
ADD CONSTRAINT uk_product_category_name UNIQUE (product_name ,category  );

ALTER TABLE products
MODIFY stock INT DEFAULT 0;

ALTER TABLE products
ADD CONSTRAINT chk_stock  CHECK(stock>=0);

ALTER TABLE products
ADD CONSTRAINT chk_product_price  CHECK(price>0);

ALTER TABLE products ADD category VARCHAR(50);

ALTER TABLE products ADD expiry_date DATE AFTER manufacturing_date;

ALTER TABLE products MODIFY stock INT DEFAULT 0;

ALTER TABLE products MODIFY category CHAR(50) DEFAULT 'Miscellaneous';

ALTER TABLE products ADD manufacturing_date DATE;

ALTER TABLE products ADD expiry_date DATE AFTER manufacturing_date;

ALTER TABLE products RENAME COLUMN product_name TO item_name;

ALTER TABLE products RENAME COLUMN price TO unit_price;
ALTER TABLE products RENAME COLUMN product_name TO item_name;

ALTER TABLE products RENAME COLUMN stock TO quantity;
ALTER TABLE products MODIFY product_name CHAR(100);

ALTER TABLE products MODIFY stock SMALLINT;

ALTER TABLE products MODIFY price DECIMAL(12,2);
ALTER TABLE products ADD CONSTRAINT chk_stock_range CHECK(stock BETWEEN 0 AND 1000);

INSERT INTO products VALUES(1,'Laptop',100000,21,'Testing','2026-01-06');
INSERT INTO products VALUES(2,"Phone",50000,'Debugging','2026-03-09');
INSERT INTO products VALUES(3,"Tab",70000," Sale", "2027-03-06");
SELECT * FROM products;


