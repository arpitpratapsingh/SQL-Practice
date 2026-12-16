use hr;

-- Level 1: Basic Select

-- 1. Display all employee records
select * from employees;

-- 2. Display the frist name, last name and salary of every employee
select first_name, last_name, salary from employees;

-- 3. Display the unique job IDs of employee
select DISTINCT job_id from employees;

-- 4. Display the unique department IDs of employees
select DISTINCT department_id from employees;

-- 5. Display employee names and salaries with meaningful column aliases
select first_name as "First Name", last_name as "Last Name", salary as "Monthly Salary" from employees;
-- or
select concat(first_name, ' ', last_name) as 'Employee Name', salary as "Monthly Salary" from employees;

-- 6. Display the annual salary of every employee
select concat(first_name, ' ', last_name) as 'Employee', salary*12 as 'Annual Salary' from employees;

-- 7. Display employee names, current salaries and salaries after a 15% increament
select concat(first_name, ' ', last_name) as Employee, salary as 'Current Salary', salary*1.15 as 'Increased Salary' from employees;

-- 8. Display the full name of each employee in a single column
select concat(first_name,' ',last_name) as 'Full Name' from employees;

-- Level 2: Filtering
-- where, and, or, not, in, between, like, null

-- 9. Display employees earning more than 5000
select * from employees where salary>5000;

-- 10. Display employees beloinging to department 50
select * from employees where department_id = 50;

-- 11. Display employees earning between 5000 and 10000;
select * from employees where salary BETWEEN 5000 and 10000;

-- 12. Display employees belonging to departments 10,20 or 50
select * from employees where department_id in(10,20,50);

-- 13. Display employees who do not belong to departments 10,20 or 50
select * from employees where department_id not in(10,20,50);

-- 14. Display employees earning more than 5000 and belonging to department 50
select * from employees where salary > 5000 and department_id = 50;

-- 15. Display employees earning more than 10000 or belonging to department 90
select * from employees where salary > 10000 or department_id = 90;

-- 16. Display employees whose first name starts with s
select * from employees where first_name like 's%';

-- 17. Display employees whose first name ends with n
select * from employees where first_name like '%n';

-- 18. Display employees whose first name contains the letter a
select * from employees where first_name like '%a%';

-- 19. Display the employees whose first name contains exactly five character.
select * from employees where first_name like '_____';

-- 20. Display employees whose second character in their first name is a
SELECT * from employees where first_name like '_a%';

-- 21. Display employees who do not receive a commission(commission_pct is NULL)
select * from employees where commission_pct is null;

-- 22. Display employees who have a manager
select * from employees where manager_id is not null;

-- 23. Display employee hired after January 1, 2005
select * from employees where hire_date > '2005-01-01';

-- Level: 3 Sorting and Limiting
-- order by, asc, desc, limit, offset

-- 24. Display employees in ascending order of salary



