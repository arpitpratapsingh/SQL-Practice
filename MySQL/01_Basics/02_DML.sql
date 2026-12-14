-- Level 1: INSERT
use companyDB;

-- Insert a department with ID 10, name IT and location Bangalore.
insert into department values(10, 'IT', 'Bangalore');

-- Insert four departments named HR, Finance, Sales and Marketing using a single query.
insert into department(dept_id, dept_name) values(2, 'HR'),(3, 'Finance'),(4, 'Sales'),(5,'Marketing');

DESCRIBE employees;
-- Insert an employee by explicitly specifying all existing column names and values.
insert INTO employees(emp_id, emp_name, salary, hire_date, email, contact_number, date_of_birth, age, dept_id) values(1, 'Arpit', 48756, '2026-12-15', 'contact.arpitpratap@gmail.com', '9027727699', '2002-09-07', 24, 1);
select * from employees;

-- Insert an employee by providing only emp_id and emp_name.
insert into employees(emp_id, emp_name) values(2, 'Atul');
select * from employees;

-- Insert five employees using a single INSERT statement.
insert into employees(emp_id, emp_name) values(3,'Glanish'),(4, 'Prem'),(5, 'Garvit'),(6, 'Aayush');

-- Insert a department without specifying its location and observe the default value.
select * from department;
INSERT into department(dept_id, dept_name) values(6, 'R&D');

-- Insert an employee with a NULL email address.
select * from employees;
insert into employees values(7,'Rachit', 57000, '2026-11-29', null, 9083973535, '2003-07-09', 23, 1);

-- Attempt to insert an employee with an existing primary key and observe the error.
insert into employees values(7,'Rachit', 57000, '2026-11-29', null, 9083973535, '2003-07-09', 23, 1);
