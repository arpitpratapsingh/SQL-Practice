-- MySQL Single-Row Functions Practice
USE hr;

-- Level 1 — Case Conversion Functions
-- UPPER(), LOWER()

-- 1. Display the first name of every employee in uppercase.
SELECT upper(first_name) from employees;

-- 2. Display the last name of every employee in lowercase.
select lower(last_name) from employees;

-- 3. Display employee email addresses in lowercase.
select lower(email) from employees;

-- 4. Display employee full names entirely in uppercase.
select upper(first_name), upper(last_name) from employees;

-- 5. Display employees whose first name is Steven using a case-independent comparison with LOWER().
select * from employees where first_name is lower("Steven"); -- wrong


-- Level 2 — Character Manipulation Functions
-- CONCAT(), CONCAT_WS(), LENGTH(), CHAR_LENGTH(), SUBSTRING('os','pos',length), INSTR('og','ch','pos','nth occu'), REPLACE(), TRIM(), LPAD(), RPAD(), LEFT(), RIGHT(), REVERSE()

-- 6. Display the full name of every employee using CONCAT().
select concat(first_name,' ', last_name) from employees;

-- 7. Display employee ID, first name and last name in a single column separated by hyphens using CONCAT_WS().


-- 8. Display the number of characters in each employee's first name.
select *, length(first_name)as "length of first name" from employees;

-- 9. Display the length of each employee's first name in bytes and characters separately.


-- 10. Display the first three characters of each employee's first name using SUBSTRING().
select SUBSTRING(first_name, 1, 3) from employees;

-- 11. Display the last three characters of each employee's last name.
select SUBSTRING(last_name, -3, 3) from employees;

-- 12. Display three characters from each employee's first name, starting from the second character.
select SUBSTRING(first_name, 2, 3) from employees;

-- 13. Display the position of the first occurrence of the letter 'a' in each employee's first name using INSTR().
select instr(first_name, 'a' ) from employees;

-- 14. Replace every lowercase 'a' in employee first names with '@'.
select replace(first_name, 'a', '@') from employees;

-- 15. Display employee first names in reverse order of characters.
select reverse(first_name) from employees;

-- 16. Remove leading and trailing spaces from the string '   MySQL   '.
select trim('   MySQL   ') from dual;

-- 17. Display employee IDs padded with zeros on the left to a total length of six characters.


-- 18. Display employee first names padded with '*' on the right to a total length of 15 characters.


-- 19. Display the first two characters of employee first names using LEFT().


-- 20. Display the last two characters of employee last names using RIGHT().



-- Level 3 — Numeric Functions
-- ROUND(), TRUNCATE(), CEIL(), FLOOR(), ABS(), MOD(), POWER(), SQRT(), SIGN()

-- 21. Display employee salaries rounded to the nearest integer.
select first_name, round(salary) from employees;

-- 22. Display employee salaries rounded to the nearest hundred.
select first_name, round(salary, -2) from employees;

-- 23. Display employee salaries rounded to the nearest thousand.
select first_name, round(salary, -3) from employees;

-- 24. Display each employee's monthly salary divided by 30, rounded to two decimal places.
select first_name, round((salary/30),2) from employees;

-- 25. Display each employee's monthly salary divided by 30, truncated to two decimal places.
select first_name, truncate((salary/30),2) from employees;

-- 26. Display the next greater or equal integer of salary divided by 30 using CEIL().
select first_name, ceil(salary/30) from employees;

-- 27. Display the next smaller or equal integer of salary divided by 30 using FLOOR().
select first_name, floor(salary/30) from employees;

-- 28. Display the absolute difference between each employee's salary and 10000.


-- 29. Display the remainder obtained by dividing employee IDs by 2 using MOD().
select mod(employee_id,2) from employees;

-- 30. Display the square of each employee ID using POWER().
select power(employee_id,2) from employees;

-- 31. Display the square root of each employee's salary.
select sqrt(salary) from employees;

-- 32. Display whether each employee's salary is below, equal to or above 10000 using SIGN().



-- Level 4 — Date and Time Functions
-- CURDATE(), CURTIME(), NOW(), YEAR(), MONTH(), DAY(), DAYNAME(), MONTHNAME(), DATEDIFF(), TIMESTAMPDIFF(), DATE_ADD(), DATE_SUB(), LAST_DAY(), DATE_FORMAT(), EXTRACT()

-- 33. Display the current system date.
select curdate() from dual;

-- 34. Display the current system time.
select curtime() from dual;

-- 35. Display the current date and time together.
select curdate(),curtime() from dual;

-- 36. Display the hiring year of every employee.
select Extract(year from hire_date) as hired_year from employees;
select year(hire_date) as hired_year from employees; -- what's the difference?

-- 37. Display the hiring month as a number.
select Month(hire_date) from employees;

-- 38. Display the hiring month as its full name.
select monthname(hire_date) from employees;

-- 39. Display the day of the month on which each employee was hired.
select day(hire_date) from employees;

-- 40. Display the weekday name on which each employee was hired.
select dayname(hire_date) from employees;

-- 41. Display the total number of days each employee has worked until today.
select datediff(curdate(), hire_date) from employees;

-- 42. Display the number of completed years each employee has worked.
select year(curdate())-year(hire_date) from employees;

-- 43. Display the number of completed months each employee has worked.
select (year(curdate())-year(hire_date))*12 from employees;

-- 44. Display the date six months after each employee's hire date.


-- 45. Display the date 30 days before each employee's hire date.


-- 46. Display the last day of the month in which each employee was hired.
select LAST_DAY(hire_date) from employees;

-- 47. Display employee hire dates in DD-MM-YYYY format.
select DATE_FORMAT(dd-mm-yyyy, hire_date); --> wrong

-- 48. Extract the hiring year and month using EXTRACT() with YEAR_MONTH.
select concat(extract(year from hire_date),' ',extract(month from hire_date)) as Year_Month from employees; --> wrong
select extract(month from hire_date) from employees; --> wrong
select * from employees;

-- Level 5 — Conversion Functions
-- CAST(), CONVERT(), STR_TO_DATE()

-- 49. Convert the string '12345' into an integer using CAST().
select cast('12345', int) from dual; --> wrong

-- 50. Convert employee IDs into character strings using CAST().


-- 51. Convert the string '2026-12-17' into a DATE using CONVERT().


-- 52. Convert the string '17-12-2026' into a DATE using STR_TO_DATE().



-- Level 6 — NULL-Handling Functions
-- IFNULL(), COALESCE(), NULLIF()

-- 53. Display employee commission percentages, replacing NULL with zero using IFNULL().


-- 54. Display employee manager IDs, replacing NULL with zero.


-- 55. Display employee department IDs, replacing NULL with 'Not Assigned' using COALESCE().


-- 56. Display the first available non-NULL value among an employee's phone number, email and the string 'Not Available'.


-- 57. Display employee salaries, returning NULL wherever the salary equals 5000 using NULLIF().



-- Level 7 — Conditional and Mixed Function Challenges
-- IF(), CASE, nested functions

-- 58. Display employee names and salaries along with 'High Salary' if salary is greater than 10000, otherwise 'Regular Salary', using IF().


-- 59. Categorize employees using CASE: Low for salaries below 5000, Medium for salaries from 5000 to 10000 inclusive, and High for salaries above 10000.


-- 60. Display employee full names in uppercase, completed years of service, annual base salary and annual salary including commission, treating NULL commission as zero. Assume commission_pct is a fractional rate applied to base salary.

