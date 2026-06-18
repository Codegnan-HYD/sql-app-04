USE vamshi_jfs_53;

                         -- Exercises – Part 1 
                         
CREATE TABLE students (
    student_id INT,
    name CHAR(50),
    email CHAR(100),
    age INT,
    city CHAR(50),
    course CHAR(50)
);

ALTER TABLE students MODIFY COLUMN name CHAR(100) NOT NULL;
ALTER TABLE students MODIFY COLUMN email CHAR(100) NOT NULL;
ALTER TABLE students MODIFY COLUMN city CHAR(50) NOT NULL, MODIFY COLUMN course CHAR(50) NOT NULL ;
ALTER TABLE students MODIFY COLUMN email CHAR(100) UNIQUE;
ALTER TABLE students MODIFY COLUMN name CHAR(50) UNIQUE, MODIFY COLUMN email CHAR(100) UNIQUE ;
ALTER TABLE students modify column city CHAR(50) DEFAULT 'Hyderabad';
ALTER TABLE students modify column course CHAR(50) DEFAULT 'java';
ALTER TABLE students MODIFY age INT CHECK(age >= 18);
ALTER TABLE students MODIFY age INT CHECK(age BETWEEN 18 AND 60);






CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(50),
    salary DECIMAL(10,2),
    department CHAR(50),
    joining_date DATE
);

ALTER TABLE employees MODIFY COLUMN department CHAR(50) NOT NULL;
ALTER TABLE employees MODIFY COLUMN emp_id INT UNIQUE;
ALTER TABLE employees MODIFY COLUMN emp_name CHAR(50) UNIQUE, MODIFY COLUMN department CHAR(50) UNIQUE;
ALTER TABLE employees modify column department CHAR(50) DEFAULT 'General';
ALTER TABLE employees modify column joining_date Date DEFAULT (currdate());
ALTER TABLE employees MODIFY salary DECIMAL(10,2) CHECK(salary > 10000);
ALTER TABLE employees MODIFY salary DECIMAL(10,2) CHECK(salary BETWEEN 10000 AND 20000);






CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(10,2),
    stock INT,
    category CHAR(50)
);

ALTER TABLE products MODIFY product_name CHAR(50) NOT NULL;
ALTER TABLE products MODIFY price DECIMAL(10,2) NOT NULL;
ALTER TABLE products ADD CONSTRAINT uk_product_category_name  UNIQUE(product_name, category);
ALTER TABLE products modify column stock INT DEFAULT 0;
ALTER TABLE products MODIFY category CHAR(50) DEFAULT 'Miscellaneous';
ALTER TABLE products MODIFY price DECIMAL(10,2) CHECK(price > 0);
ALTER TABLE products MODIFY stock INT CHECK(stock > 0);
ALTER TABLE products MODIFY stock INT CHECK(stock BETWEEN 0 AND 1000);


DROP TABLE students;
DROP TABLE employees;
DROP TABLE products;


                                -- Exercises – Part 2 --



CREATE TABLE students (
    student_id INT,
    name CHAR(30),
    age INT,
    city CHAR(30)
);

ALTER TABLE students MODIFY COLUMN name CHAR(50) ;
ALTER TABLE students MODIFY COLUMN city CHAR(100);
ALTER TABLE students MODIFY COLUMN age TINYINT;
ALTER TABLE students MODIFY COLUMN name VARCHAR(75) ;
ALTER TABLE students RENAME COLUMN name to student_name;
ALTER TABLE students RENAME COLUMN city to location;
ALTER TABLE students ADD COLUMN email VARCHar(100);
ALTER TABLE students ADD COLUMN phone VARCHar(15);


CREATE TABLE employees (
    emp_id INT,
    emp_name CHAR(40),
    salary DECIMAL(8,2),
    department CHAR(30)
);
ALTER TABLE employees MODIFY COLUMN salary DECIMAL(10,2);
ALTER TABLE employees MODIFY COLUMN department CHAR(60) ;
ALTER TABLE employees MODIFY COLUMN emp_name CHAR(80) ;
ALTER TABLE employees RENAME COLUMN emp_name to employee_name;
ALTER TABLE employees RENAME COLUMN salary to monthly_salary;
ALTER TABLE employees RENAME COLUMN department to dept_name;
ALTER TABLE employees ADD COLUMN joining_date DATE;
ALTER TABLE employees ADD COLUMN bonus DECIMAL(8,2);




CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(8,2),
    stock INT
);

ALTER TABLE products MODIFY COLUMN product_name CHAR(100) ;
ALTER TABLE products MODIFY COLUMN stock SMALLINT;
ALTER TABLE products MODIFY COLUMN price DECIMAL(12,2);
ALTER TABLE products RENAME COLUMN product_name to item_name;
ALTER TABLE products RENAME COLUMN stock to quantity;
ALTER TABLE products RENAME COLUMN price to unit_price;
ALTER TABLE products ADD COLUMN category VARCHar(50);
ALTER TABLE products ADD COLUMN manufacturing_date DATE;
ALTER TABLE products ADD COLUMN expiry_date DATE after manufacturing_date ;







