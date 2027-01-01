-- ==========================================
-- EXISTS AND NOT EXISTS - REINFORCEMENT
-- SET 01: FUNDAMENTALS
-- ==========================================

USE scott;

-- Q1. Display departments having at least
--     one employee.
select d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno);

-- Q2. Display departments having no employees.
select d.deptno from scott.dept d where not exists (select 1 from scott.emp e where e.deptno = d.deptno);

-- Q3. Display employees who manage at least
--     one other employee.
select * from scott.emp m where exists (select 1 from scott.emp e where m.empno = e.mgr);

-- Q4. Display employees who do not manage
--     any other employee.
select * from scott.emp m where not exists (select 1 from scott.emp e where e.mgr = m.empno);

-- Q5. Display departments having at least
--     one employee working as a CLERK.
select d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno and job = 'CLERK');

-- Q6. Display departments having no employee
--     working as a CLERK.
select d.deptno from scott.dept d where not exists (select 1 from scott.emp e where e.deptno = d.deptno and job = 'CLERK');

-- ==========================================
-- EXISTS AND NOT EXISTS - REINFORCEMENT
-- SET 02: INTERMEDIATE
-- ==========================================

USE scott;

-- Q1. Display departments containing employees
--     but having no employee working as a CLERK.
select d.deptno from scott.dept d where exists( select 1 from scott.emp e where e.deptno = d.deptno) and not exists( select 1 from scott.emp e where e.deptno = d.deptno and e.job = 'CLERK');

-- Q2. Display departments having at least one
--     MANAGER and at least one SALESMAN.
select d.dname, d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno and e.job = 'MANAGER') and exists (select 1 from scott.emp e where e.deptno = d.deptno and e.job = 'SALESMAN');

-- Q3. Display departments having at least one
--     CLERK but no MANAGER.
select d.dname, d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno and e.job = 'CLERK') and not exists (select 1 from scott.emp e where e.deptno = d.deptno and e.job = 'MANAGER');

-- Q4. Display employees who have at least one
--     colleague in their own department earning
--     the same salary.
--     Do not compare an employee with themselves.
select * from scott.emp e where exists (select 1 from scott.emp e1 where e.deptno = e1.deptno and e.sal = e1.sal and e.empno <> e1.empno);

-- Q5. Display employees whose salary is greater
--     than every other employee's salary
--     in their own department.
--     Exclude ties.
select * from scott.emp e where not exists(select 1 from scott.emp e1 where e1.deptno = e.deptno and e.sal <= e1.sal and e.empno <> e1.empno);

-- Q6. Display job designations in which
--     no employee receives a positive commission.
select job from scott.emp e group by job having not exists (select 1 from scott.emp e1 where e1.job = e.job and e1.comm > 0);

-- Q7. Display managers who have at least one
--     subordinate working in a different
--     department from them.
select m.* from scott.emp m where exists (select 1 from scott.emp e where e.mgr = m.empno and e.deptno <> m.deptno);

-- Q8. Display departments containing employees
--     where every employee earns at least 1500.
select d.deptno, d.dname from scott.dept d where exists(select 1 from scott.emp e where e.deptno = d.deptno ) and not exists (select 1 from scott.emp e where e.deptno = d.deptno and e.sal < 1500);

-- ==========================================
-- EXISTS AND NOT EXISTS - REINFORCEMENT
-- SET 03: ADVANCED
-- ==========================================

USE scott;

-- q1. display departments containing employees
--     where every employee receives a positive
--     commission.
select distinct deptno from scott.emp e where not exists (select 1 from scott.emp e1 where e.deptno = e1.deptno and (e1.comm <=0 and e1.comm is null)); -- correction for null values

-- Q2. Display employees who earn more than
--     every employee working as a CLERK
--     in the company.
select * from scott.emp e where not exists (select 1 from scott.emp e1 where e1.job = 'CLERK' and e.sal <= e1.sal);

-- Q3. Display employees who receive a positive
--     commission but have no colleague in their
--     own department receiving a higher commission.
select * from scott.emp e where e.comm >0 and not exists(select 1 from scott.emp e1 where e1.deptno = e.deptno and e1.comm > e.comm);


-- Q4. Display managers who directly manage
--     at least one employee but have no
--     subordinate earning more than them.
select m.* from scott.emp m where exists (select 1 from scott.emp e where e.mgr = m.empno) and not exists (select 1 from scott.emp e where e.mgr = m.empno and e.sal > m.sal);

-- Q5. Display job designations that exist in
--     both department 10 and department 30
--     but do not exist in department 20.
select distinct job from scott.emp e where exists (select 1 from scott.emp e1 where e.job = e1.job and e1.deptno = 10) and exists (select 1 from scott.emp e1 where e.job = e1.job and e1.deptno = 30) and not exists (select 1 from scott.emp e1 where e.job = e1.job and e1.deptno = 20);

-- Q6. Display departments containing employees
--     where no two different employees earn
--     the same salary.
select distinct deptno from scott.emp e where exists(select 1 from scott.emp e1 where e.deptno = e1.deptno) and not exists (select 1 from scott.emp e1 where e.deptno = e1.deptno and e.empno <> e1.empno and e.sal = e1.sal);

select distinct deptno from scott.emp e where not exists (select 1 from scott.emp e1 where e.deptno = e1.deptno and e.empno <> e1.empno and e.sal = e1.sal);
-- Q7. Display departments containing employees
--     where every employee earns more than
--     the company's average salary.
select d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno) and not exists (select 1 from scott.emp e where e.deptno = d.deptno and e.sal <= (select avg(sal) from scott.emp e));

select e.sal from scott.emp e where e.sal > avg(sal); ---> it's an invalid syntax because aggregate functions run after where clasue and we are it where clasue where avg(sal) hasn't been caluculated so it will throw an error


-- Q8. Display employees who earn the lowest
--     salary within their own job designation.
--     Include all tied employees.
select * from scott.emp e where not exists (select 1 from scott.emp e1 where e1.job = e.job and e.sal > e1.sal);
