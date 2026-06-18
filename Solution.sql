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

-- Make the name column in the students table mandatory.
ALTER TABLE students MODIFY COLUMN name CHAR(50) NOT NULL;

-- Modify the email column in the students table so it cannot contain NULL values.
ALTER TABLE students MODIFY COLUMN email CHAR(100) NOT NULL;

-- Esnure that every employee has a department assigned.
ALTER TABLE employees MODIFY COLUMN department CHAR(50) NOT NULL;

-- Make the product_name column mandatory.
ALTER TABLE products MODIFY COLUMN product_name CHAR(50) NOT NULL;

-- Modify the price column so that it always contains a value.
ALTER TABLE products MODIFY COLUMN price DECIMAL(10,2) NOT NULL;

-- Make both city and course columns in the students table NOT NULL
ALTER TABLE students MODIFY COLUMN city CHAR(50) NOT NULL, MODIFY COLUMN course CHAR(50) NOT NULL;

-- Add a UNIQUE constraint to the email column of the students table.
ALTER TABLE students MODIFY COLUMN email CHAR(100) UNIQUE;

-- Ensure that every employee ID is unique.
ALTER TABLE employees MODIFY COLUMN emp_id INT UNIQUE;

-- Add a UNIQUE constraint to the product_name column.
ALTER TABLE products MODIFY COLUMN product_name CHAR(50) UNIQUE;

-- Make the combination of emp_name and department unique.
ALTER TABLE employees ADD CONSTRAINT uk_emp_dept UNIQUE(emp_name, department);

-- Ensure that no two students have the same combination of name and email.
ALTER TABLE students ADD CONSTRAINT uk_name_email UNIQUE(name,email);

-- Add a UNIQUE constraint named uk_product_category_name on product_name and category.
ALTER TABLE products ADD CONSTRAINT `uk_product_category_name` UNIQUE(product_name,category);

-- Set the default city of students to 'Hyderabad'.
 ALTER TABLE studentS MODIFY COLUMN city CHAR(50) DEFAULT 'Hyderabad';
 
 -- Set the default department of employees to 'General'.
 ALTER TABLE employees MODIFY COLUMN department CHAR(50) DEFAULT 'General';

-- Set the default stock quantity of products to 0.
ALTER TABLE products MODIFY COLUMN stock INT DEFAULT 0;

-- Set the default course of students to 'Java'.
ALTER TABLE students MODIFY COLUMN course CHAR(50) DEFAULT 'Java';

-- Set the default joining date of employees to the current date.
ALTER TABLE employees MODIFY COLUMN joining_date DATE DEFAULT (CURDATE());

-- Set the default category of products to 'Miscellaneous'
ALTER TABLE products MODIFY COLUMN category CHAR(50) DEFAULT 'Miscellaneous';

-- Ensure that student age is at least 18.
ALTER TABLE students MODIFY COLUMN age INT CHECK(age>=18);

-- Ensure that employee salary is greater than 10000.
ALTER TABLE employees MODIFY COLUMN salary INT CHECK(salary>10000);

-- Ensure that product price is greater than 0.
ALTER TABLE products MODIFY COLUMN price INT CHECK(price>10);

-- Ensure that stock quantity cannot be negative.
ALTER TABLE products MODIFY COLUMN stock INT CHECK(stock>=0);

-- Allow only ages between 18 and 60 in the students table.
ALTER TABLE students MODIFY COLUMN age INT CHECK((age>=18) AND (age<=60));

-- Ensure that salary is between 10000 and 200000.
ALTER TABLE employees MODIFY COLUMN salary INT CHECK((salary>=10000) AND (salary<=200000));

-- Ensure that product stock is between 0 and 1000.
ALTER TABLE products MODIFY COLUMN stock INT CHECK((stock>=0) AND (stock<=1000));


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
    salary DECIMAL(8 , 2 ),
    department CHAR(30)
); 
CREATE TABLE products (
    product_id INT,
    product_name CHAR(50),
    price DECIMAL(8 , 2 ),
    stock INT
);

-- Increase the size of the name column in the students table from 30 to 50 characters.
ALTER TABLE students MODIFY COLUMN name CHAR(50);

-- Modify the city column in the students table to store up to 100 characters.
ALTER TABLE students MODIFY COLUMN city CHAR(100);

-- Change the data type of age from INT to TINYINT.
ALTER TABLE students MODIFY COLUMN age TINYINT ;

-- Modify the salary column to DECIMAL(10,2).
ALTER TABLE employees MODIFY COLUMN salary DECIMAL(10,2);

-- Increase the length of the department column to 60 characters.
ALTER TABLE employees MODIFY COLUMN department CHAR(60);

-- Modify the product_name column to store up to 100 characters.
ALTER TABLE products MODIFY COLUMN product_name CHAR(100);

-- Change the stock column data type from INT to SMALLINT.
ALTER TABLE products MODIFY COLUMN stock SMALLINT;

-- Modify the price column to DECIMAL(12,2).
ALTER TABLE products MODIFY COLUMN price DECIMAL(12,2);

-- Change the emp_name column length to 80 characters.
ALTER TABLE employees MODIFY COLUMN emp_name CHAR(80);

-- Modify the name column in the students table to VARCHAR(75).
ALTER TABLE students MODIFY COLUMN name VARCHAR(75);

-- Rename the name column in the students table to student_name.
ALTER TABLE students RENAME COLUMN name TO student_name;

-- Rename the city column in the students table to location.
ALTER TABLE students RENAME COLUMN city TO location;

-- Rename the emp_name column in the employees table to employee_name.
ALTER TABLE employees RENAME COLUMN emp_name TO employee_name;

-- Rename the salary column in the employees table to monthly_salary.
ALTER TABLE employees RENAME COLUMN salary TO monthly_salary;

-- Rename the department column to dept_name.
ALTER TABLE employees RENAME COLUMN department TO dept_name;

-- Rename the product_name column in the products table to item_name.
ALTER TABLE products RENAME COLUMN product_name TO item_name;

-- Rename the stock column to quantity.
ALTER TABLE products RENAME COLUMN stock TO quantity;

-- Rename the price column to unit_price.
ALTER TABLE products RENAME COLUMN price TO unit_price;

-- Add a column email of type VARCHAR(100) to the students table
ALTER TABLE students ADD COLUMN email VARCHAR(100);

-- Add a column phone of type VARCHAR(15) to the students table.
ALTER TABLE students ADD COLUMN phone VARCHAR(15);

-- Add a column joining_date of type DATE to the employees table.
ALTER TABLE employees ADD COLUMN joining_date DATE;

-- Add a column bonus of type DECIMAL(8,2) to the employees table.
ALTER TABLE employees ADD COLUMN bonus DECIMAL(8,2);

-- Add a column category of type VARCHAR(50) to the products table.
ALTER TABLE products ADD COLUMN category VARCHAR(50);

-- Add a column manufacturing_date of type DATE to the products table.
ALTER TABLE products ADD COLUMN manufacturing_date DATE;

--- Add a column expiry_date of type DATE after the manufacturing_date column.
ALTER TABLE products ADD COLUMN expiry_date DATE AFTER manufacturing_date;









