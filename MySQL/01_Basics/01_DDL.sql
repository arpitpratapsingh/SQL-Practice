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
    detp_id int primary key,
    dept_name varchar(50),
    location varchar(50)
);

-- Display the structure of emoployee table
DESCRIBE employee;

-- Rename the employee table to employees
rename table employee to employees;

-- Create a temporary practice table named TEST_EMPLOYEE, then delete its structure permanently.
create table test_employees(
    eid int primary key,
    ename varchar(50)
);
describe test_employees;