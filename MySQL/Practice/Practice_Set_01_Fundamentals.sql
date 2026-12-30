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
select * from scott.emp e where not exists (select 1 from scott.emp e1 where e.deptno = e1.deptno and e.sal >= e1.sal and e.empno <> e1.empno);

-- Q6. Display job designations in which
--     no employee receives a positive commission.


-- Q7. Display managers who have at least one
--     subordinate working in a different
--     department from them.


-- Q8. Display departments containing employees
--     where every employee earns at least 1500.