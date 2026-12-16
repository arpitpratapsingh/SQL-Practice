-- MySQL Single-Row Functions Practice
USE hr;

-- Level 1 — Case Conversion Functions
-- UPPER(), LOWER()

-- 1. Display the first name of every employee in uppercase.


-- 2. Display the last name of every employee in lowercase.


-- 3. Display employee email addresses in lowercase.


-- 4. Display employee full names entirely in uppercase.


-- 5. Display employees whose first name is Steven using a case-independent comparison with LOWER().



-- Level 2 — Character Manipulation Functions
-- CONCAT(), CONCAT_WS(), LENGTH(), CHAR_LENGTH(), SUBSTRING(), INSTR(), REPLACE(), TRIM(), LPAD(), RPAD(), LEFT(), RIGHT(), REVERSE()

-- 6. Display the full name of every employee using CONCAT().


-- 7. Display employee ID, first name and last name in a single column separated by hyphens using CONCAT_WS().


-- 8. Display the number of characters in each employee's first name.


-- 9. Display the length of each employee's first name in bytes and characters separately.


-- 10. Display the first three characters of each employee's first name using SUBSTRING().


-- 11. Display the last three characters of each employee's last name.


-- 12. Display three characters from each employee's first name, starting from the second character.


-- 13. Display the position of the first occurrence of the letter 'a' in each employee's first name using INSTR().


-- 14. Replace every lowercase 'a' in employee first names with '@'.


-- 15. Display employee first names in reverse order of characters.


-- 16. Remove leading and trailing spaces from the string '   MySQL   '.


-- 17. Display employee IDs padded with zeros on the left to a total length of six characters.


-- 18. Display employee first names padded with '*' on the right to a total length of 15 characters.


-- 19. Display the first two characters of employee first names using LEFT().


-- 20. Display the last two characters of employee last names using RIGHT().



-- Level 3 — Numeric Functions
-- ROUND(), TRUNCATE(), CEIL(), FLOOR(), ABS(), MOD(), POWER(), SQRT(), SIGN()

-- 21. Display employee salaries rounded to the nearest integer.


-- 22. Display employee salaries rounded to the nearest hundred.


-- 23. Display employee salaries rounded to the nearest thousand.


-- 24. Display each employee's monthly salary divided by 30, rounded to two decimal places.


-- 25. Display each employee's monthly salary divided by 30, truncated to two decimal places.


-- 26. Display the next greater or equal integer of salary divided by 30 using CEIL().


-- 27. Display the next smaller or equal integer of salary divided by 30 using FLOOR().


-- 28. Display the absolute difference between each employee's salary and 10000.


-- 29. Display the remainder obtained by dividing employee IDs by 2 using MOD().


-- 30. Display the square of each employee ID using POWER().


-- 31. Display the square root of each employee's salary.


-- 32. Display whether each employee's salary is below, equal to or above 10000 using SIGN().



-- Level 4 — Date and Time Functions
-- CURDATE(), CURTIME(), NOW(), YEAR(), MONTH(), DAY(), DAYNAME(), MONTHNAME(), DATEDIFF(), TIMESTAMPDIFF(), DATE_ADD(), DATE_SUB(), LAST_DAY(), DATE_FORMAT(), EXTRACT()

-- 33. Display the current system date.


-- 34. Display the current system time.


-- 35. Display the current date and time together.


-- 36. Display the hiring year of every employee.


-- 37. Display the hiring month as a number.


-- 38. Display the hiring month as its full name.


-- 39. Display the day of the month on which each employee was hired.


-- 40. Display the weekday name on which each employee was hired.


-- 41. Display the total number of days each employee has worked until today.


-- 42. Display the number of completed years each employee has worked.


-- 43. Display the number of completed months each employee has worked.


-- 44. Display the date six months after each employee's hire date.


-- 45. Display the date 30 days before each employee's hire date.


-- 46. Display the last day of the month in which each employee was hired.


-- 47. Display employee hire dates in DD-MM-YYYY format.


-- 48. Extract the hiring year and month using EXTRACT() with YEAR_MONTH.



-- Level 5 — Conversion Functions
-- CAST(), CONVERT(), STR_TO_DATE()

-- 49. Convert the string '12345' into an integer using CAST().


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

