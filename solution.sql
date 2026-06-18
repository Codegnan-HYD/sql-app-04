USE sql_db;

/*----------------------------------------Exercises – Part 1---------------------------------------*/

CREATE TABLE students (
    student_id INT,
    name CHAR(50),
    email CHAR(100),
    age INT,
    city CHAR(50),
    course CHAR(50)
);
drop table employees;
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


# 1. Make the name column in the students table mandatory.
ALTER TABLE students MODIFY COLUMN name CHAR(50) NOT NULL;

# 2. Modify the email column in the students table so it cannot contain NULL values.
ALTER TABLE students MODIFY email CHAR(100) NOT NULL;

# 3. Ensure that every employee has a department assigned.
ALTER TABLE employees MODIFY department CHAR(50) NOT NULL;

# 4. Make the product_name column mandatory.
ALTER TABLE products MODIFY product_name CHAR(50) NOT NULL;

# 5. Modify the price column so that it always contains a value.
ALTER TABLE products MODIFY price DECIMAL(10,2) NOT NULL;

# 6. Make both city and course columns in the students table NOT NULL.
ALTER TABLE students MODIFY city CHAR(50) NOT NULL, MODIFY course CHAR(50) NOT NULL;

# 7. Add a UNIQUE constraint to the email column of the students table.
ALTER TABLE students MODIFY email CHAR(100) UNIQUE;

# 8. Ensure that every employee ID is unique
ALTER TABLE employees MODIFY emp_id INT UNIQUE;

# 9. Add a UNIQUE constraint to the product_name column.
ALTER TABLE products MODIFY product_name CHAR(50) UNIQUE;

# 10. Make the combination of emp_name and department unique.
ALTER TABLE employees MODIFY emp_name CHAR(50) UNIQUE, MODIFY department CHAR(50) UNIQUE;

# 11. Ensure that no two students have the same combination of name and email.
ALTER TABLE students MODIFY name CHAR(50) UNIQUE, MODIFY email CHAR(100) UNIQUE;

# 12. Add a UNIQUE constraint named uk_product_category_name on product_name and category.
ALTER TABLE products ADD CONSTRAINT `uk_product_category_name` UNIQUE(product_name,category);

# 13. Set the default city of students to 'Hyderabad'.
ALTER TABLE students MODIFY city CHAR(50) DEFAULT 'Hyderabad';

# 14. Set the default department of employees to 'General'.
ALTER TABLE employees MODIFY department CHAR(50) DEFAULT 'General';

# 15. Set the default stock quantity of products to 0.
ALTER TABLE products MODIFY stock INT DEFAULT 0;

# 16. Set the default course of students to 'Java'.
ALTER TABLE students MODIFY course CHAR(50) DEFAULT 'Java';

# 17. Set the default joining date of employees to the current date.
ALTER TABLE employees MODIFY joining_date DATE DEFAULT (CURDATE());

# 18. Set the default category of products to 'Miscellaneous'.
ALTER TABLE products MODIFY category CHAR(50) DEFAULT 'Miscellaneous';

# 19. Ensure that student age is at least 18.
ALTER TABLE students MODIFY age INT CHECK (age >= 18);

# 20. Ensure that employee salary is greater than 10000.
ALTER TABLE employees MODIFY salary DECIMAL(10,2) CHECK (salary > 10000);

# 21. Ensure that product price is greater than 0.
ALTER TABLE products MODIFY price DECIMAL(10,2) CHECK (price > 0);

# 22. Ensure that stock quantity cannot be negative.
ALTER TABLE products MODIFY stock INT CHECK (stock >= 0);

# 23. Allow only ages between 18 and 60 in the students table.
ALTER TABLE students MODIFY age INT CHECK (age >= 18 AND age <= 60);

# 24. Ensure that salary is between 10000 and 200000.
ALTER TABLE employees MODIFY salary DECIMAL(10,2) CHECK (salary > 10000 AND salary <= 200000);

# 25. Ensure that product stock is between 0 and 1000.
ALTER TABLE products MODIFY stock INT CHECK (stock >= 0 AND stock <= 1000);


/*----------------------------------------Exercises – Part 2---------------------------------------*/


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

# 26. Increase the size of the name column in the students table from 30 to 50 characters.
ALTER TABLE students MODIFY name CHAR(50);

# 27. Modify the city column in the students table to store up to 100 characters.
ALTER TABLE students MODIFY city CHAR(100);

# 28. Change the data type of age from INT to TINYINT.
ALTER TABLE students MODIFY age TINYINT;

# 29. Modify the salary column to DECIMAL(10,2).
ALTER TABLE employees MODIFY salary DECIMAL(10,2);

# 30. Increase the length of the department column to 60 characters.
ALTER TABLE employees MODIFY department CHAR(60);

# 31. Modify the product_name column to store up to 100 characters.
ALTER TABLE products MODIFY product_name CHAR(100);

# 32. Change the stock column data type from INT to SMALLINT.
ALTER TABLE products MODIFY stock SMALLINT;

# 33. Modify the price column to DECIMAL(12,2).
ALTER TABLE products MODIFY price DECIMAL(12,2);

# 34. Change the emp_name column length to 80 characters.
ALTER TABLE employees MODIFY emp_name CHAR(80);

# 35. Modify the name column in the students table to VARCHAR(75).
ALTER TABLE students MODIFY name VARCHAR(75);

# 36. Rename the name column in the students table to student_name.
ALTER TABLE students RENAME COLUMN name TO student_name;

# 37. Rename the city column in the students table to location.
ALTER TABLE students RENAME COLUMN city TO location;

# 38. Rename the emp_name column in the employees table to employee_name.
ALTER TABLE employees RENAME COLUMN emp_name TO employee_name;

# 39. Rename the salary column in the employees table to monthly_salary.
ALTER TABLE employees RENAME COLUMN salary TO monthly_salary;

# 40. Rename the department column to dept_name.
ALTER TABLE employees RENAME COLUMN department TO dept_name;

# 41. Rename the product_name column in the products table to item_name.
ALTER TABLE products RENAME COLUMN product_name TO item_name;

# 42. Rename the stock column to quantity.
ALTER TABLE products RENAME COLUMN stock TO quantity;

# 43. Rename the price column to unit_price.
ALTER TABLE products RENAME COLUMN price TO unit_price;

# 44. Add a column email of type VARCHAR(100) to the students table.
ALTER TABLE students ADD COLUMN email VARCHAR(100);

# 45. Add a column phone of type VARCHAR(15) to the students table.
ALTER TABLE students ADD COLUMN phone VARCHAR(15);

# 46. Add a column joining_date of type DATE to the employees table.
ALTER TABLE employees ADD COLUMN joining_date DATE;

# 47. Add a column bonus of type DECIMAL(8,2) to the employees table.
ALTER TABLE employees ADD COLUMN bonus DECIMAL(8,2);

# 48. Add a column category of type VARCHAR(50) to the products table.
ALTER TABLE products ADD COLUMN category VARCHAR(50);

# 49. Add a column manufacturing_date of type DATE to the products table.
ALTER TABLE products ADD COLUMN manufacturing_date DATE;

# 50. Add a column expiry_date of type DATE after the manufacturing_date column.
ALTER TABLE products ADD COLUMN expiry_date DATE AFTER manufacturing_date;