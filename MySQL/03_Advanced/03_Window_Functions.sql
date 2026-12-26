-- ==========================================
-- WINDOW FUNCTIONS
-- Schema: SCOTT
-- ==========================================

USE scott;

-- ==========================================
-- 1. AGGREGATE WINDOW FUNCTIONS
-- ==========================================

-- Q1. Display each employee's name, salary
--     and the average salary of the company.
select ename, sal, avg(sal) over() as avg_company_sal from scott.emp;

-- Q2. Display each employee's name, salary
--     and the total salary of the company.
select ename, sal, sum(sal) over() as total_company_sal from scott.emp;

-- Q3. Display each employee's name, salary
--     and the maximum salary of the company.
select ename, sal, max(sal) over() as max_sal_in_company from scott.emp;

-- Q4. Display each employee's name, department
--     number and the average salary of their
--     own department.
select ename, deptno, avg(sal) over(partition by deptno) as dept_avg_sal from scott.emp;

-- Q5. Display each employee's name, salary
--     and the maximum salary of their own
--     department.
select ename, sal, max(sal) over(partition by deptno) as max_sal_in_dept from scott.emp;

-- Q6. Display each employee's name, department
--     number and the total number of employees
--     in their own department.
select ename, deptno, count(empno) over(partition by deptno) as total_no_of_emps_in_dept from scott.emp;


-- Q7. Display each employee's name, job, salary
--     and the average salary of their own job
--     designation.
select ename, job, sal, avg(sal) over(partition by job) as avg_sal_in_job from scott.emp;


-- Q8. Display each employee's name, salary
--     and the difference between their salary
--     and their department's average salary.
select ename, sal, (sal - avg(sal) over(partition by deptno)) as diff_bw_sal_and_avg_sal from scott.emp;

-- ==========================================
-- 2. RANKING WINDOW FUNCTIONS
-- ==========================================

-- Q9. Display each employee's name, salary
--     and row number based on salary in
--     descending order.
select ename, sal, ROW_NUMBER() over(order by sal desc) as row_num from scott.emp;

-- Q10. Rank all employees based on salary
--      in descending order using RANK().
select ename, sal, rank() over(order by sal desc) as sal_rank from scott.emp;

-- Q11. Rank all employees based on salary
--      in descending order using DENSE_RANK().
select ename, sal, DENSE_RANK() over(order by sal desc) as sal_dense_rank from scott.emp;

-- Q12. Display each employee's name, department
--      number, salary and salary rank within
--      their own department using DENSE_RANK().
select ename, deptno, sal, DENSE_RANK() over(partition by deptno order by sal) as sal_rank_in_dept from scott.emp;

-- Q13. Assign a row number to each employee
--      within their own department based on
--      joining date, earliest first.
select ename,hiredate, deptno, ROW_NUMBER() over(partition by deptno order by hiredate asc) as hiring_order from scott.emp;


-- Q14. Display each employee's name, job,
--      salary and salary rank within their
--      own job designation using RANK().
select ename, job, sal, rank() over(partition by job order by sal) as sal_rank_in_a_job from scott.emp;


-- Q15. Display each employee's name, salary
--      and the results of ROW_NUMBER(), RANK()
--      and DENSE_RANK() in the same query,
--      based on salary in descending order.
select ename, sal, ROW_NUMBER() over(order by sal desc) as row_num, RANK() over(order by sal desc) as rank_r, DENSE_RANK() over(order by sal desc) as dense_rank_r from scott.emp;

-- ==========================================
-- 3. APPLICATIONS OF RANKING FUNCTIONS
-- ==========================================

-- Q16. Display employees earning the third-highest
--      distinct salary in the company.
select ename,sal from(select ename,sal, DENSE_RANK() over(order by sal desc) as row_num from scott.emp) as temp where row_num = 3;


-- Q17. Display employees earning the second-lowest
--      distinct salary in the company.
select ename, sal from(select ename, sal, DENSE_RANK() over(order by sal) as row_num from scott.emp) as temp where row_num = 2;


-- Q18. Display the top 3 distinct salary earners
--      in the company, including ties.
select ename, sal from(select ename, sal, dense_rank() over(order by sal desc) as sal_rank from scott.emp) as t where sal_rank <=3;


-- Q19. Display the highest-paid employees in
--      each department, including ties.
select ename, sal, deptno from( select ename, sal, deptno, dense_rank() over(partition by deptno order by sal desc) as drank from scott.emp) as temp where drank = 1;

-- Q20. Display employees earning the second-highest
--      distinct salary in their own department.
select ename, sal, deptno from (select ename, sal, deptno, dense_rank() over(partition by deptno order by sal desc) as drank from scott.emp) as temp where drank = 2;


-- Q21. Display exactly the top 2 employees by
--      salary from each department (if available).
--      Break salary ties using empno in ascending order.
select empno, ename, sal, deptno from (select empno,ename, sal, deptno, ROW_NUMBER() over(partition by deptno order by sal desc, empno asc) rnum from scott.emp) as temp where rnum <=2;

-- Q22. Display employees earning the fourth-highest
--      distinct salary in the company.
select empno,ename,sal from(select empno, ename, sal, dense_rank() over(order by sal desc) sal_rank from scott.emp) as temp where sal_rank = 4;


-- Q23. Display employees earning the third-lowest
--      distinct salary within their own department.
select ename, sal, deptno from(select empno, ename, sal, deptno, dense_rank() over(partition by deptno order by sal) as sal_rank_in_dept from scott.emp) as temp where sal_rank_in_dept = 3;


-- Q24. Display exactly the 3 lowest-paid employees
--      from each department (if available).
--      Break salary ties using empno in ascending order.
select empno, ename, sal, deptno from(select empno, ename, sal, deptno, row_number() over(partition by deptno order by sal, empno) as row_num from scott.emp) as temp where row_num <=3;

-- Q25. Display employees earning the second-lowest
--      distinct salary in their own job designation.
--      Include all employees with tied salaries.
select ename, job, sal from( select ename, job, sal, dense_rank() over(partition by job order by sal asc) as drank from scott.emp) as temp where drank = 2;


-- Q26. Display exactly the top 2 highest-paid
--      employees from each job designation.
--      Break salary ties using empno in ascending order.
select empno, ename, job, sal from(select empno, ename, job, sal, row_number() over(partition by job order by sal desc, empno asc) as rownum from scott.emp) as temp where rownum <= 2;

-- ==========================================
-- 4. LAG AND LEAD
-- ==========================================

-- Q27. Display each employee's name, salary
--      and the preceding employee's salary.
--      Order by salary ASC, empno ASC.
select empno, ename, sal, lag(sal) over(order by sal asc, empno asc) as pre_emp_sal from scott.emp;


-- Q28. Display each employee's name, salary
--      and the following employee's salary.
--      Order by salary ASC, empno ASC.
select empno, ename, sal, lead(sal) over(order by sal asc, empno asc) as fol_emp_sal from scott.emp;



-- Q29. Display each employee's name, salary
--      and the salary of the employee two
--      rows before them.
--      Order by salary ASC, empno ASC.
--      Return 0 if no such row exists.
select empno, ename, sal, lag(sal, 2, 0) over(order by sal asc, empno asc) as prev_emp_sal from scott.emp;


-- Q30. Display each employee's name, department
--      number, salary and the preceding salary
--      within their own department.
--      Order by salary ASC, empno ASC.
select empno, ename, deptno, sal, lag(sal) over(partition by deptno order by sal asc, empno asc) as prev_sal from scott.emp;


-- Q31. Display each employee's name, salary
--      and the difference between their salary
--      and the preceding employee's salary.
--      Order by salary ASC, empno ASC.
select empno, ename, sal, (sal - lag(sal) over(order by sal asc, empno asc)) as sal_diff from scott.emp;


-- Q32. Display each employee's name, hiredate
--      and the joining date of the next employee
--      hired within their own department.
--      Order by hiredate ASC, empno ASC.
select empno, ename, deptno, hiredate, lead(hiredate) over(partition by deptno order by hiredate asc, empno asc) as next_emp_join_date from scott.emp;

-- ==========================================
-- 5. FIRST_VALUE, LAST_VALUE AND NTH_VALUE
-- ==========================================

-- Q33. Display each employee's name, salary
--      and the highest salary in the company
--      using FIRST_VALUE().
select ename, sal, FIRST_VALUE(sal) over(order by sal desc) as highest_sal from scott.emp;


-- Q34. Display each employee's name, department
--      number, salary and the lowest salary in
--      their department using FIRST_VALUE().
select ename, deptno, sal, FIRST_VALUE(sal) over(partition by deptno order by sal asc) as lowest_sal from scott.emp;


-- Q35. Display each employee's name, department
--      number, salary and the highest salary in
--      their department using LAST_VALUE().
--      Order by salary ASC.
select ename, deptno, sal, LAST_VALUE(sal) over(partition by deptno order by sal asc rows between unbounded preceding and unbounded following) as highest_sal from scott.emp; 


-- Q36. Display each employee's name, department
--      number and the name of the earliest hired
--      employee in their department.
--      Break ties using empno ASC.
select ename, empno, deptno, FIRST_VALUE(ename) over(partition by deptno order by hiredate asc, empno asc) as first_hired_emp from scott.emp;


-- Q37. Display each employee's name, department
--      number and the salary of the second
--      highest-paid employee in their department
--      using NTH_VALUE().
--      Break ties using empno ASC.
select ename, deptno, sal, NTH_VALUE(sal, 2) over(partition by deptno order by sal desc, empno asc rows between unbounded preceding and unbounded following) as second_sal from scott.emp;

-- ==========================================
-- 6. RUNNING TOTALS AND MOVING AVERAGES
-- ==========================================

-- Q38. Display each employee's name, salary
--      and running total of salaries.
--      Order by salary ASC, empno ASC.
select ename, sal, sum(sal) over(order by sal asc, empno asc rows between unbounded preceding and current row) as running_total from scott.emp;


-- Q39. Display each employee's name, department
--      number, salary and running total of
--      salaries within their own department.
--      Order by salary ASC, empno ASC.
select ename, deptno, sal, sum(sal) over(partition by deptno order by sal asc, empno asc rows between unbounded preceding and current row) as running_total from scott.emp;


-- Q40. Display each employee's name, salary
--      and running average of salaries.
--      Order by salary ASC, empno ASC.
select ename, sal, avg(sal) over(order by sal asc, empno asc rows between unbounded preceding and current row) as running_avg from scott.emp;


-- Q41. Display each employee's name, salary
--      and moving average of their salary
--      and the preceding two employees' salaries.
--      Order by salary ASC, empno ASC.
select ename, sal, avg(sal) over(order by sal asc, empno asc rows between 2 preceding and current row) as moving_avg from scott.emp;


-- Q42. Display each employee's name, department
--      number, salary and the sum of salaries
--      of the preceding, current and following
--      employees within their own department.
--      Order by salary ASC, empno ASC.
select ename, deptno, sal, sum(sal) over(partition by deptno order by sal asc, empno asc rows between 1 preceding and 1 following) as sliding_w from scott.emp;


-- Q43. Display each employee's name, salary
--      and cumulative number of employees hired
--      up to their position in hiring order.
--      Order by hiredate ASC, empno ASC.
select ename, sal, count(*) over(order by hiredate asc, empno asc rows between unbounded preceding and current row) as cumulative_hired from scott.emp order by hiredate asc, empno asc;

-- ==========================================
-- 7. DISTRIBUTION WINDOW FUNCTIONS
-- ==========================================

-- Q44. Divide all employees into 4 salary groups,
--      with the highest-paid employees in group 1.
--      Break ties using empno ASC.



-- Q45. Display each employee's name, department
--      number, salary and relative salary rank
--      within their own department.
--      Use PERCENT_RANK() with salary ASC.



-- Q46. Display each employee's name, salary
--      and the proportion of employees earning
--      less than or equal to their salary.
--      Use CUME_DIST().