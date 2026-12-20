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
 

