-- ============================================
-- MySQL Multi-Row Functions Practice
-- Schema: SCOTT
-- Total Questions: 20
-- ============================================

USE scott;

-- Level 1: COUNT()
-- ============================================
select * from scott.emp;
-- 1. Display the total number of employees.
select count(*) from scott.emp;

-- 2. Display the number of employees having a non-NULL commission.
select count(*) from scott.emp where comm is not null;
-- or
select count(comm) from scott.emp; -- it will work because by defalut count() leaves the null values

-- 3. Display the number of employees working in department 30.
select count(*) from scott.emp where deptno = 30;

-- 4. Display the number of employees who do not have a manager.
select count(*) from scott.emp where mgr is null;

-- 5. Display the number of distinct job designations.
select count(distinct job) as jobs from scott.emp; 

-- Level 2: SUM()
-- ============================================

-- 6. Display the total monthly salary of all employees.
select sum(sal) as total_monthly_sal from scott.emp;

-- 7. Display the total annual salary of all employees.
select sum(sal)*12 as total_ann_sal from scott.emp;

-- 8. Display the total salary of employees working as SALESMAN.
select sum(sal) as total_sal_of_all_salesman from scott.emp where job = 'salesman';

-- Level 3: AVG()
-- ============================================

-- 9. Display the average salary of all employees.
select avg(sal) as avg_sal from scott.emp;

-- 10. Display the average salary of employees working in department 20.
select avg(sal) as avg_sal_dep_20 from scott.emp where deptno = 20;

-- 11. Display the average commission, ignoring NULL values.
select avg(comm) as avg_comm from scott.emp WHERE comm is not null;
-- or
select avg(comm) as avg_comm from scott.emp; -- because avg() automatically leaves the null values

-- 12. Display the average commission, treating NULL values as zero.
select avg(coalesce(comm,0)) as avg_comm from scott.emp; -- important

-- Level 4: MIN() and MAX()
-- ============================================

-- 13. Display the highest salary among all employees.
select max(sal) from scott.emp;

-- 14. Display the lowest salary among employees with the job MANAGER.
select min(sal) from scott.emp where job = 'manager';

-- 15. Display the earliest hiring date.
select min(hiredate) from scott.emp;

-- 16. Display the most recent hiring date.
select max(hiredate) from scott.emp;

-- Level 5: Mixed Challenges
-- ============================================

-- 17. Display the difference between the highest and lowest salaries.
select max(sal)-min(sal) as diff_bw_lowest_and_highest_sal from scott.emp;

-- 18. Display the average salary rounded to two decimal places.
select round(avg(sal),2) from scott.emp;

-- 19. Display the number of employees having NULL commissions
--     using two COUNT() functions without using WHERE.
select count(*)-count(comm) as null_comm_count from scott.emp;

-- 20. Display the employee count, total salary, average salary,
--     minimum salary and maximum salary in a single query.
select count(*) as total_emp, sum(sal) as total_sal, avg(sal) as avg_sal, min(sal) as min_sal, max(sal) as max_sal from scott.emp;

-- ============================================
-- End of Multi-Row Functions Practice
-- ============================================
 

-- ============================================
-- MySQL GROUP BY & HAVING Practice
-- Schema: SCOTT
-- Total Questions: 20
-- ============================================

USE scott;

-- Level 1: Basic GROUP BY
-- ============================================

-- 1. Display the number of employees in each department.
select deptno, count(*) from scott.emp group by deptno;

-- 2. Display the number of employees in each job designation.
select job, count(*) from scott.emp group by job;

-- 3. Display the total monthly salary of each department.
select sum(sal), deptno from scott.emp group by deptno;

-- 4. Display the average salary of each job designation.
select avg(sal), job from scott.emp group by job;

-- 5. Display the minimum and maximum salaries of each department.
select min(sal),max(sal),deptno from scott.emp group by deptno;

-- 6. Display the number of employees hired in each year.
select count(*), extract(year from hiredate) from scott.emp group by extract(year from hiredate);

-- Level 2: GROUP BY with WHERE
-- ============================================

-- 7. Display the number of employees earning more than 1500
--    in each department.
select count(*), deptno from scott.emp where sal > 1500 group by deptno;

-- 8. Display the average salary of each department,
--    excluding employees working as MANAGER.
select max(sal), deptno from scott.emp where job <> 'manager' group by deptno;

-- 9. Display the total commission of each department,
--    considering only employees having a non-NULL commission.
select sum(comm), deptno from scott.emp where comm is not null group by deptno;

-- Level 3: GROUP BY with HAVING
-- ============================================

-- 10. Display departments having more than 3 employees.
select count(*), deptno from scott.emp group by deptno having count(*) > 3;

-- 11. Display job designations having at least 2 employees.
select count(*), job from scott.emp group by job having count(*) >= 2;

-- 12. Display departments whose total salary exceeds 9000.
select sum(sal), deptno from scott.emp group by deptno having sum(sal)>9000;

-- 13. Display job designations whose average salary exceeds 2000.
select avg(sal), deptno from scott.emp group by deptno having avg(sal)>2000;

-- 14. Display departments whose minimum salary is greater than 1000.
select min(sal),deptno from scott.emp group by deptno having min(sal) > 1000;

-- 15. Display departments having more than 2 distinct job designations.
select count(distinct job) as distinct_jobs, deptno from scott.emp where deptno is not null group by deptno having count(distinct job) > 2

-- Level 4: Grouping by Multiple Columns
-- ============================================

-- 16. Display the number of employees for each combination
--     of department number and job designation.
select deptno, job, count(*) as emp_count from scott.emp where deptno is not null group by deptno, job;

-- 17. Display the average salary for each combination
--     of department number and job designation.
select deptno, job ,avg(sal) as avg_sal from scott.emp group by deptno, job order by deptno, job; -- important

-- Level 5: Mixed Challenges
-- ============================================

-- 18. Display department numbers, employee counts and average
--     salaries, sorted by average salary in descending order.
select deptno, count(*), avg(sal) from scott.emp group by deptno order by avg(sal) desc;

-- 19. Display departments having more than 2 employees
--     earning above 1000.
select deptno from scott.emp where sal > 1000 group by deptno having count(*) > 2; 

-- 20. Display department numbers, employee counts, total salaries
--     and average salaries rounded to two decimal places.
--     Consider only employees earning more than 1000.
--     Include only departments whose total qualifying salary
--     exceeds 5000.
--     Sort the result by total salary in descending order.
select deptno, count(*), round(sum(sal),2), round(avg(sal),2) from scott.emp where sal > 1000 group by deptno having sum(sal) >  5000 order by sum(sal) desc;

-- ============================================
-- End of GROUP BY & HAVING Practice
-- ============================================