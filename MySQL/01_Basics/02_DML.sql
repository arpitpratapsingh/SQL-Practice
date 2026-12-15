-- Level 1: INSERT
use companyDB;

-- Insert a department with ID 10, name IT and location Bangalore.
insert into department values(10, 'IT', 'Bangalore');

-- Insert four departments named HR, Finance, Sales and Marketing using a single query.
insert into department(dept_id, dept_name) values(2, 'HR'),(3, 'Finance'),(4, 'Sales'),(5,'Marketing');

DESCRIBE employees;
-- Insert an employee by explicitly specifying all existing column names and values.
insert INTO employees(emp_id, emp_name, salary, hire_date, email, contact_number, date_of_birth, age, dept_id) values(1, 'Arpit', 48756, '2026-12-15', 'contact.arpitpratap@gmail.com', '9087729691', '2005-10-19', 24, 1);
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

-- Level 2: Update

-- update the salary of employee 101 to 45000
update employees set salary = 45000 where emp_id = 1;
SELECT * from employees;

-- Increase every employee's salary by 10%
update employees set salary = salary * 1.10;
SELECT * from employees;

-- Update the IT department location to Hydrabad
update department set location = 'Hydrabad' where dept_name = 'IT';
SELECT * from department;

-- Increase the salary of employees belonging to department 10 by ₹5,000
update employees set salary = 5000 where dept_id = 1;
select * from employees;

-- Update the email and contact number of a particular employee using a single query
update employees set email = 'arpit@gmail.com', contact_number = 9020203892 where emp_id = 1;
SELECT * from employees;

-- Update the salary to ₹30,000 for employees whose salary is NULL
UPDATE employees SET salary = 30000 where salary is null;
select * from employees;

-- Transfer an employee from department 10 to department 20
update employees set dept_id = 2 where emp_id = 1;

-- Increase the salary by 15% for employees earning less than ₹30,000
update employees set salary = salary*1.15 where salary < 30000;
select * from employees;

-- Level 3: Delete

-- Delete an employee using their employee ID
insert into employees(emp_id, emp_name) values(8, 'Ramesh');
select * from employees;
delete from employees where emp_id = 8;
select * from employees;

-- Delete employees whose salary is less than ₹20,000
delete from employees where salary < 30000;
select * from employees;

-- Delete employees who do not belong to any department.
delete from employees where dept_id is null;
select * from employees;

-- Delete employees hired before January 1, 2020
delete from employees where hire_date = '2020-01-01';

-- Attempt to delete a department referenced by an employee and observe the foreign key error.
delete from department where dept_id = 1;

-- Delete an employee who has records in employee_document and observe the effect of ON DELETE CASCADE
alter table employees drop constraint fk_emp_dept;
alter table employees add constraint fk_emp_dept foreign key (dept_id) references department(dept_id) on delete CASCADE;
delete from department where dept_id = 1;
SELECT * from employees;
