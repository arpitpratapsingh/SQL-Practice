-- ==========================================
-- MIXED SQL ASSESSMENT - SET 01
-- Schema: SCOTT
-- ==========================================

USE scott;

-- Q1. Display employees earning more than
--     the average salary of their department.
select e1.ename from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- Q2. Display department names and the number
--     of employees working in each department.
--     Include departments having no employees.
select d.dname, d.deptno, (select count(e.empno) from scott.emp e where e.deptno = d.deptno) as emp_count from scott.dept d;


-- Q3. Display employees earning the third-highest
--     distinct salary in the company.
--     Include all tied employees.
select ename, sal, deptno from(select ename, sal, deptno, dense_rank() over(order by sal desc) as dr from scott.emp) as temp where dr = 3;


-- Q4. Display each employee's name, salary,
--     manager's name and manager's salary.
--     Include employees having no manager.
select e.ename as emp_name, e.sal as emp_sal, m.ename as mgr_name, m.sal as mgr_sal from scott.emp e left join scott.emp m on e.mgr = m.empno;

-- Q5. Display departments having at least
--     3 employees and an average salary
--     greater than 2000.
select d.deptno from scott.dept d where (select avg(e.sal) from scott.emp e where e.deptno = d.deptno) > 2000 and (select count(e.empno) from scott.emp e where e.deptno = d.deptno) >= 3;


-- Q6. Display employees who earn the same
--     salary as another employee working
--     in their own department.
select e1.ename, e1.deptno, e1.sal from scott.emp e1 where e1.sal =any (select e2.sal from scott.emp e2 where e1.deptno = e2.deptno and e1.empno <> e2.empno);


-- Q7. Display employees who earn more than
--     their respective managers.
select e.ename, e.sal from scott.emp e where e.sal > (select m.sal from scott.emp m where e.mgr = m.empno);


-- Q8. Display the department name having
--     the highest total salary expenditure.
--     Include ties.
select dname, deptno, total_sal from(select d.dname, d.deptno, sum(e.sal) as total_sal, dense_rank() over(order by sum(e.sal) desc) as dr from scott.dept d join scott.emp e on d.deptno = e.deptno group by d.deptno) as temp where dr = 1;


-- Q9. Display employees who do not manage
--     any other employee.
select m.ename from scott.emp m where not exists (select 1 from scott.emp e where m.empno = e.mgr);


-- Q10. Display exactly the top 2 highest-paid
--      employees from each department.
--      Break salary ties using empno ASC.
select ename, deptno, sal from(select ename, deptno, sal, row_number() over(partition by deptno order by sal desc, empno asc) as rn from scott.emp) as temp where rn <= 2;


-- Q11. Display employees whose salary is
--      greater than every employee working
--      as a CLERK.
select e1.ename, e1.job, e1.sal, e1.deptno from scott.emp e1 where e1.sal >all (select e2.sal from scott.emp e2 where job = 'CLERK');

-- Q12. Display each employee's name, salary,
--      department number and the difference
--      between their salary and their own
--      department's average salary.
select e1.ename, e1.sal, e1.deptno, (e1.sal-(select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno)) as diff_bw_sal_and_davg from scott.emp e1;


-- Q13. Display the earliest hired employee
--      from each department.
--      Include all employees with tied dates.
select ename, hiredate from(select ename, hiredate, dense_rank() over(partition by deptno order by hiredate asc) as drank from scott.emp) as temp where drank = 1;


-- Q14. Display each employee's name, salary
--      and cumulative salary expenditure
--      within their own department based on
--      hiring order.
--      Break hiring date ties using empno ASC.
select ename, sal, hiredate, deptno, sum(sal) over(partition by deptno order by hiredate asc, empno asc rows between unbounded preceding and current row) as cumulative_sal_expense from scott.emp;


-- Q15. Display departments in which no
--      employee earns more than 3000.
--      Exclude departments having no employees.
select d.deptno from scott.dept d where not exists (select 1 from scott.emp e where e.sal > 3000 and e.deptno = d.deptno) and exists(select 1 from scott.emp e where e.deptno = d.deptno);

