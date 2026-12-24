USE scott;

-- ==========================================
-- 1. SINGLE-ROW SUBQUERIES
-- ==========================================

-- Q1. Display employees earning more than SMITH.
select * from scott.emp where sal>(
    SELECT SAl FROM SCOTT.EMP WHERE ENAME = 'SMITH'
);

-- Q2. Display employees having the same job as ALLEN.
select * from scott.emp where job = (
    select job from scott.emp where ename = 'ALLEN'
);

-- Q3. Display employees earning less than the average salary
--     of all employees.
select * from scott.emp where sal < (
    select avg(sal) from scott.emp
);

-- Q4. Display the employee(s) earning the maximum salary.
select * from scott.emp where sal = (
    select max(sal) from scott.emp
);

-- ==========================================
-- 2. MULTIPLE-ROW SUBQUERIES
-- ==========================================

-- Q5. Display employees working in departments located
--     in DALLAS or CHICAGO using IN.
select * from scott.emp where deptno in(
    select deptno from scott.dept where loc in('DALLAS','CHICAGO')
);

-- Q6. Display departments that have no employees
--     using NOT IN.
select deptno, dname from scott.dept where deptno not in (
    select deptno from scott.emp where deptno is not null
);

-- Q7. Display employees earning more than at least one
--     employee of department 30 using ANY.
select * from scott.emp where sal > any (
    select sal from scott.emp where deptno = 30
);

-- Q8. Display employees earning more than every
--     employee of department 30 using ALL.
select * from scott.emp where sal > all (
    select sal from scott.emp where deptno = 30
);

-- ==========================================
-- 3. NESTED SUBQUERIES
-- ==========================================

-- Q9. Display the department name of the employee(s)
--     earning the maximum salary.
select dname from scott.dept where deptno in (
    select deptno from scott.emp where sal in (
        select max(sal) from scott.emp
    )
);

-- Q10. Display employees working in the same department
--      as the employee(s) earning the minimum salary.
select * from scott.emp where deptno in (
    select deptno from scott.emp where sal in (
        select min(sal) from scott.emp
    )
);

-- ==========================================
-- 4. SCALAR SUBQUERIES (SELECT CLAUSE)
-- ==========================================

-- Q11. Display each employee's name, salary and
--      the average salary of all employees.
select ename, sal, (select avg(sal) from scott.emp) as avg_sal from scott.emp;

-- Q12. Display each employee's name, salary and
--      the difference between their salary and
--      the average salary of all employees.
select ename, sal, round(sal-(select avg(sal) from scott.emp),2) as diff_sal from scott.emp;

-- ==========================================
-- 5. INLINE SUBQUERIES (FROM CLAUSE)
-- ==========================================

-- Q13. Create an inline view containing employees
--      of department 30 and display all its records.
select * from(select * from scott.emp where deptno = 30) e;

-- Q14. Calculate the average salary of each department
--      inside an inline view and display its records.
select * from(select deptno, avg(sal) as avg_sal_of_parti_dept from scott.emp group by deptno) as temp; 

-- Q15. Calculate the average salary of each department
--      inside an inline view and display only those
--      departments whose average salary exceeds 2000.
select * from(select deptno, avg(sal) as avg_sal from scott.emp group by deptno) e where e.avg_sal > 2000;

-- ==========================================
-- 6. CORRELATED SUBQUERIES
-- ==========================================

-- Q16. Display each employee's name, salary and the average salary of their own department.
select e1.ename, e1.sal, (select avg(e2.sal) from scott.emp e2 where e2.deptno = e1.deptno) as avg_sal from scott.emp e1;

-- Q17. Display employees earning more than the
--      average salary of their own department.
select e1.ename, e1.sal from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q18. Display employees earning the maximum salary
--      in their respective departments.
select e1.ename, e1.sal from scott.emp e1 where e1.sal = (select max(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- ==========================================
-- 7. EXISTS AND NOT EXISTS
-- ==========================================

-- Q19. Display departments that have at least
--      one employee using EXISTS.
select d.dname from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno);

-- Q20. Display departments that have no employees
--      using NOT EXISTS.
select d.dname from scott.dept d where not exists(select 1 from scott.emp e where e.deptno = d.deptno);
-- 
-- 
-- Extras in CORRELATED
-- -- Q1. Display each employee's name and department name
--     using a correlated scalar subquery.
select e1.ename, (select d.dname from scott.dept d where e1.deptno = d.deptno) as dept_name from scott.emp e1;

-- Q2. Display each employee's name and department location
--     using a correlated scalar subquery.
select e.ename, (select d.loc from scott.dept d where e.deptno = d.deptno) as dept_loc from scott.emp e;

-- Q3. Display each employee's name and the total number
--     of employees in their own department.
select e1.ename, (select count(*) from scott.emp e2 where e1.deptno = e2.deptno) as emp_in_same_dept from scott.emp e1;

-- Q4. Display each employee's name and the maximum
--     salary of their own department.
select e1.ename, (select max(sal) from scott.emp e2 where e1.deptno = e2.deptno) as max_sal_in_own_dept from scott.emp e1;

-- Q5. Display each employee's name and the average
--     salary of their own department.
select e1.ename, (select avg(sal) from scott.emp e2 where e1.deptno = e2.deptno) as avg_sal_of_same_dept from scott.emp e1;

-- Q6. Display employees earning the maximum salary
--     in their own department.
select e1.ename from scott.emp e1 where e1.sal = (select max(sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q7. Display employees earning the minimum salary
--     in their own department.
select e1.ename from scott.emp e1 where e1.sal = (select min(sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q8. Display employees earning more than the
--     average salary of their own department.
select e1.ename from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q9. Display employees earning less than the
--     average salary of their own department.
select e1.ename from scott.emp e1 where e1.sal < (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q10. Display employees who work in departments
--      having more than 4 employees.
select e1.ename from scott.emp e1 where (select count(e2.empno) from scott.emp e2 where e1.deptno = e2.deptno) > 4;

-- Q11. Display employees who earn more than
--      their respective managers.
select e.ename from scott.emp e where e.sal > (select m.sal from scott.emp m where m.empno = e.mgr);

-- Q12. Display departments having more than
--      3 employees using a correlated subquery.
select d.deptno from scott.dept d where (select count(e.empno) from scott.emp e where d.deptno = e.deptno) > 3;

-- Q13. Display employees who earn the same salary
--      as at least one other employee in their
--      own department.
select e1.ename from scott.emp e1 where e1.sal = any (select e2.sal from scott.emp e2 where e1.deptno = e2.deptno and e1.empno <> e2.empno);

--> EXISTS AND NOT EXISTS

-- Q1. Display departments that have at least
--     one employee using EXISTS.
select d.dname from scott.dept d where EXISTS (select * from scott.emp e where d.deptno = e.deptno);

-- Q2. Display departments that have no
--     employees using NOT EXISTS.
select d.dname from scott.dept d where not exists(select * from scott.emp e where d.deptno = e.deptno);

-- Q3. Display employees who manage at least
--     one other employee using EXISTS.
select e1.ename from scott.emp e1 where exists (select * from scott.emp e2 where e1.empno = e2.mgr);

-- Q4. Display employees who do not manage
--     any employee using NOT EXISTS.
select e1.ename from scott.emp e1 where not exists (select * from scott.emp e2 where e1.empno = e2.mgr);

-- Q5. Display employees who have at least one
--     other employee earning the same salary
--     in their own department using EXISTS.
select e1.ename from scott.emp e1 where exists(select * from scott.emp e2 where e1.deptno = e2.deptno and e1.sal = e2.sal and e1.empno <> e2.empno);

-- Q1. Display employees earning more than the
--     average salary of all employees.
select ename from scott.emp where sal > (select avg(sal) from scott.emp);

-- Q2. Display employees working in departments
--     located in CHICAGO.
select ename from scott.emp where deptno in (select deptno from scott.dept where loc = 'CHICAGO');

-- Q3. Display each employee's name, salary
--     and their manager's name.
select e.ename, e.sal, (select m.ename from scott.emp m where e.mgr = m.empno) as mgr_name from scott.emp e;

-- Q4. Display departments whose total employee
--     salary exceeds 9000.
select d.dname from scott.dept d where (select sum(sal) from scott.emp e where d.deptno = e.deptno) > 9000;

-- Q5. Display employees earning the second-highest
--     distinct salary in the company.
select ename from scott.emp where sal = (select max(sal) from scott.emp where sal < (select max(sal)from scott.emp));

-- Q6. Display employees who earn more than the
--     average salary of their own department.
select e1.ename from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q7. Display departments that have no employee
--     working as a CLERK.
select d.dname from scott.dept d where not exists (select 1 from scott.emp e where d.deptno = e.deptno and e.job = 'CLERK'); 

-- Q8. Display employees who earn the same salary
--     as at least one other employee in the company.
select e1.ename from scott.emp e1 where e1.sal =any (select e2.sal from scott.emp e2 where e1.empno <> e2.empno);

-- Q9. Display each department's name and its
--     total number of employees, including
--     departments having zero employees.
select d.dname, (select count(*) from scott.emp e where e.deptno = d.deptno) as total_employees from scott.dept d;

-- Q10. Display departments whose average salary
--      exceeds the company's average salary.
select d.deptno, d.dname from scott.dept d where (select avg(e1.sal) from scott.emp e1 where e1.deptno = d.deptno) > ( select avg(e2.sal) from scott.emp e2);

-- Q11. Display departments that have no employee
--     earning more than 2000.
select d.deptno from scott.dept d where 2000 >= all (select e.sal from scott.emp e where d.deptno = e.deptno);

-- Q12. Display employees who earn the same salary
--     as an employee from a different department.
select e1.ename from scott.emp e1 where e1.sal = any (select e2.sal from scott.emp e2 where e1.deptno <> e2.deptno);

-- Q13. Using an inline subquery, display the department
--     number and total salary of the department
--     having the highest total salary.
select deptno, total_sal from(select deptno, sum(sal) as total_sal from scott.emp group by deptno) as t order by total_sal desc limit 1;