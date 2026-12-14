-- Level 1: Basic DDL

-- create a database
create DATABASE companyDB;

-- set companyDB as a current database
use companyDB;

-- Create an EMPLOYEE table with EMP_ID (INT), EMP_NAME (VARCHAR(50)), SALARY (DECIMAL(10,2)), and HIRE_DATE (DATE).
create table employee(
    emp_id int primary key,
    emp_name varchar(50),
    salary DECIMAL(10,2),
    hire_date DATE
);

--Create a DEPARTMENT table with DEPT_ID (INT), DEPT_NAME (VARCHAR(50)), and LOCATION (VARCHAR(50)).
create table department(
    dept_id int primary key,
    dept_name varchar(50),
    location varchar(50)
);

-- Display the structure of emoployee table
DESCRIBE employee;

-- Rename the employee table to employees
rename table employee to employees;
DESCRIBE employees;

-- Create a temporary practice table named TEST_EMPLOYEE, then delete its structure permanently.
create table test_employees(
    eid int primary key,
    ename varchar(50)
);
describe test_employees;

drop table test_employees; 

-- Level 2: ALTER TABLE 
-- ADD, MODIFY, CHANGE, DROP COLUMN

-- Add an EMAIL column of type VARCHAR(100) to EMPLOYEES

alter table employees add email varchar(100);

-- Add a PHONE_NUMBER column of type varchar
alter table employees add PHONE_NUMBER varchar(10);

-- Change emp_name to varchar(100) without renaming it
alter table employees modify column emp_name varchar(100);

-- Rename phone_number to contact_number while keeping its datatype
alter table employees rename column phone_number to contact_number;

DESCRIBE employees;

-- Add a bonus column of type decimal(8,2) with a default value of 0
alter table employees add bonus decimal(8,2) default 0;

-- Drop bonus column
alter table employees drop column bonus;

-- Add a date_of_birth column of type date
alter table employees add column date_of_birth date;

-- Level 3: Constraints

-- PRIMARY KEY, UNIQUE, NOT NULL, DEFAULT, CHECK

-- Make emp_id the primary key of employees
alter table employees modify column emp_id int primary key;

-- Make dept_id the primary key of department
alter table department drop primary key;
DESCRIBE department;
alter table department modify column dept_id int primary key;
alter table department rename column detp_id to dept_id;

-- Apply a not null constraint to emp_name
alter table employees modify column emp_name varchar(100) not null;
DESCRIBE employees;

-- Apply a unique constraint to email
alter table employees modify column email varchar(100) unique;

-- Add a check constraint ensuring salary is greater than 0
alter table EMPLOYEES modify column salary decimal(10,2) check (salary != 0);

-- Set the default value of location in department to 'banglore'
alter table department modify column location varchar(50) default 'Banglore';
describe department;

-- Add and age column to employees with a check constraint requiring age >= 18
alter table employees add column age int check (age>=18);

DESCRIBE employees;

-- Create a project table with project_id as an auto-incrementing primary key, project_name as not null, and budget with a check constraint requiring budget >= 10000.


-- Level 4: Foreign Keys and relationships
-- REFERENCES, ON DELETE, composite keys

-- Add a DEPT_ID column to EMPLOYEES and make it a foreign key referencing DEPARTMENT(DEPT_ID)
alter TABLE employees add column dept_id int, add constraint fk_emp_dept foreign key(dept_id) REFERENCES department(dept_id);

DESCRIBE employees;

-- Create a DEPENDENT table with DEPENDENT_ID as its primary key, DEPENDENT_NAME as NOT NULL, and EMP_ID as a foreign key referencing EMPLOYEES(EMP_ID)

create table DEPENDENT(
    dependent_id int primary key,
    dependent_name varchar(50) not null,
    emp_id int,
    foreign key(emp_id) references employees(emp_id)
);

DESCRIBE dependent;

-- Create an EMPLOYEE_DOCUMENT table with a foreign key referencing EMPLOYEES(EMP_ID), using ON DELETE CASCADE.

create table EMPLOYEE_DOCUMENT(
    document_id int,
    emp_id int,
    foreign key(emp_id) references employees(emp_id) on delete CASCADE
);
describe EMPLOYEE_DOCUMENT;

-- Remove the foreign key constraint from DEPENDENT without deleting the EMP_ID column.







