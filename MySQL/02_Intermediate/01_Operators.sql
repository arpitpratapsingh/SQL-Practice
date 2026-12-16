use hr;

-- Level 1: Arithmetic Operators
-- + - * / Div % Mod

-- 1. Display employee names and their annual salaries
SELECT first_name, salary*12 as annual_salary from employees;

-- 2. Display employee salaries after an increment of 2500
SELECT first_name, salary+2500 as incremented_salary from employees;

-- 3. Display employees salaries after a deduction of 1500
SELECT first_name, salary, salary-1500 as reduced_salary from employees;

-- 4. Display employee salaries after 20% increament
select first_name, salary, salary*1.20 as increamented_salary from employees;

-- 5. Display the weekly equivalent of each employee's monthly salary using salary * 12/52
select first_name, salary, salary*(12/52) as weekly_pay from employees;

-- 6. Display the integer quotient obtained by dividing salary by 1000
select first_name, salary, salary div 1000 from employees;

-- 7. Display the remainder obtained by dividing salary by 1000
select salary mod 1000 from employees;

-- 8. Display employees whose employee IDs are even
select * from employees where employee_id mod 2 = 0;

-- Level 2: Comparison Operators
-- = != <> > < >= <=

-- 9. Displyay employees whose salary is equal to 5000
select * from employees where salary = 5000;

-- 10. Display employees whose salary is not equal to 5000 using !=
select * from employees where salary != 5000;

-- 11. Perform previous question using <>
select * from employees where salary <> 5000;

-- 12. Diaplay employees earning more than 10000;
select * from employees where salary > 10000;

-- 13. Display employees earning less than 10000.
select * from employees where salary < 3000;

-- 14. Display employees earning at least 8000
select * from employees where salary >= 8000;

-- 15. Display employees earning at most 6000
select * from employees where salary <= 6000;

-- Level 3: Logical Operators
-- and, or, not, xor

-- 16. Display employees earning more than 5000 and working in department 50
select * from employees where salary > 5000 and department_id = 50;

-- 17. Display employees working in department 30 or department 90
select * from employees where department_id = 30 or department_id = 90;

-- 18. Display employees who are not working in department 50 using NOT
select * from employees where department_id not in(50);

-- 19. Display employees earning between 5000 and 10000 using AND
select * from employees where salary >= 5000 and salary <= 10000;

-- 20. Display employees working in department 50 or 80 and earning more than 6000
select * from employees where department_id in(50,80) and salary > 6000;

-- 21. Display employees who either earn more than 10000 or belong to department 90, but not both, using xor

-- 22. Display employees who do not satisfy the condition of earning more than 5000 and working in department 50(important)
select * from employees where not(salary > 5000 and department_id = 50);

-- 23. Display employees belonging to department 30,50 or 80 using only OR
select * from employees where department_id = 30 or department_id = 50 or department_id = 80; 

-- Level 4: Special Operators
-- in, not in, between, not between

-- 24. Display employees belonging to departments 10,20,30 and 50 using IN
select * from employees where department_id in(10,20,30,50);

-- 25. Display employees with non-NULL department IDs who do not belong to departments 10, 20 or 50
select * from employees where department_id is not null and department_id not in(10,20,50);

-- 26. Display employees earning between 4000 and 8000 using BETWEEN
select * from employees where salary between 4000 and 8000;

-- 27. Display employees earning outside the range of 4000 to 8000
select * from employees where salary not between 4000 and 8000;

-- 28. Display employees hired between January 1, 2005 and December 31, 2007
select * from employees where hire_date between '2005-01-01' and '2007-12-31';

-- 29. Display employees whose job ID is IT_PROG, ST_CLERK or SA_REP
select * from employees where job_id in('IT_PROG', 'ST_CLERK', 'SA_REP');

-- 30. Display employees whose employee ID is between 110 and 150 and whose salary is not between 3000 and 6000
select * from employees where employee_id between 110 and 150 and salary not between 3000 and 6000;

-- Level 5: Pattern Matching Operators
-- like, not liken, %, _, regexp

-- 31. Display employees whose first name starts with A
select * from employees where first_name like 'A%';

-- 32. Display employees whose last name ends with n
select * from employees where last_name like '%n';

-- 33. Display employees whose first name contains the letter e
select * from employees where first_name like '%e%';

-- 34. Display employees whose first name contains exactly six characters
select * from employees where first_name like '______';

-- 35. Display employees whose third character in their first name is a
select * from employees where first_name like '__a%';

-- 36. Display employees whose first name starts with S and ends with n
select * from employees where first_name like 'S%n';

-- 37. Display employees whose first name does not contain the letter a
select * from employees where first_name not like '%a%';

-- 38. Display employees whose first name contains at least five characters using LIKE
select * from employees where first_name like '_____%';

-- 39. Display employees whose first name starts with a vowel using REGEXP

-- Level 6: Null Operators
-- is null, is not null, <=>

-- 40. Display employees who do not receive a commission (NULL commission)
select * from employees where commission_pct is null;

-- 41. Display employees who have a non-NULL commission percentage
select * from employees where commission_pct is not null;

-- 42. Display employees who do not have a manager
select * from employees where manager_id is null;

-- 43. Display employees who have not been assigned a department
select * from employees where department_id is null;

-- 44. Display employees with a NULL commission using MySQL's NULL-safe equality operator (<=>)

-- Level 7: Mixed Operatror Challanges
-- operator precedence and combined conditions

-- 45. Display employees earning more than 5000 but less than 15000, belonging to department 50 or 80
select * from employees where salary > 5000 and salary < 15000 and department_id in (50, 80);

-- 46. Display employees whose first name starts with A or S and whose salary exceeds 6000
select * from employees where (first_name like 'A%' or first_name like 'S%') and salary > 6000;

-- 47. Display employees who receive a positive commission and earn between 5000 and 12000
select * from employees where commission_pct > 0 and salary between 5000 and 12000;

-- 48. Display employees with odd employee IDs who do not belong to departments 30 or 50, excluding NULL department IDs
select * from employees where employee_id mod 2 <> 0 and department_id not in(30,50) and department_id is not null;

-- 49. Display employees hired after 2005 whose salary is outside the range of 4000 to 8000 and who have a manager(Confirm once)
select * from employees where hire_date >= '2006-01-01' and salary not between 4000 and 8000 and manager_id is not null; 

-- 50. Display employees who either belong to department 90 and earn more than 10000, or belong to department 50 and earn less than 5000
select * from employees where department_id = 90 and salary > 10000 or department_id = 50 and salary < 5000;





