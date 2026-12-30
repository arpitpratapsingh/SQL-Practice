-- ==========================================
-- MIXED SQL ASSESSMENT - SET 02
-- Schema: SCOTT
-- ==========================================

USE scott;

-- Q1. Display employees earning more than
--     the average salary of their own job
--     designation.
select e1.ename from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.job = e2.job);

-- Q2. Display department names, total number
--     of employees and total salary expenditure.
--     Include departments having no employees.
--     Display 0 for their salary expenditure.
select d.dname, count(e.empno) as emp_count, coalesce(sum(e.sal), 0) as total_sal from scott.dept d left join scott.emp e on d.deptno = e.deptno group by d.dname; --> use null value logic to show sum as zero for operations

-- Q3. Display employees earning the second-highest
--     distinct salary in their own department.
--     Include all tied employees.
select * from(select *, dense_rank() over(partition by deptno order by sal desc) as dr from scott.emp) as temp where dr = 2;


-- Q4. Display employees working in the same
--     department as their respective managers.
select e.ename, e.deptno, e.mgr, m.ename, m.deptno, m.empno from scott.emp e join scott.emp m on e.mgr = m.empno where e.deptno = m.deptno;


-- Q5. Display job designations having more
--     than 2 employees and a total salary
--     expenditure greater than 5000.
select job, count(empno) as emp_count, sum(sal) from scott.emp group by job having count(empno) > 2 and sum(sal) > 5000;


-- Q6. Display employees earning the same salary
--     as another employee working in a
--     different department.
select e1.* from scott.emp e1 where e1.sal =any (select e2.sal from scott.emp e2 where e1.deptno <> e2.deptno); -- > need to check


-- Q7. Display managers who manage at least
--     2 employees.
--     Also display the number of employees
--     directly reporting to them.
select m.*, count(e.empno) from scott.emp e inner join scott.emp m on e.mgr = m.empno group by m.empno having count(e.empno) >=2;


-- Q8. Display the department names having
--     the lowest average salary.
--     Exclude departments having no employees.
--     Include ties.
select dname from(select d.dname, avg(e.sal) as avg_sal, dense_rank() over(order by avg(e.sal) asc) as dr from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by d.deptno, d.dname) as temp where dr = 1;


-- Q9. Display employees who earn more than
--     every employee working in department 30.
select e1.* from scott.emp e1 where e1.sal >all (select e2.sal from scott.emp e2 where deptno = 30);


-- Q10. Display employees earning the top 2
--      distinct salaries within their own
--      job designation.
--      Include all tied employees.
select * from(select *, dense_rank() over(partition by job order by sal desc) as dr from scott.emp) as temp where dr <= 2;


-- Q11. Display departments in which every
--      employee earns more than 1000.
--      Exclude departments having no employees.
select e.deptno from scott.emp e group by e.deptno having min(sal) > 1000; -- > very important all columns in having clause should be inside aggregate function( but columns used in gropu by can appear directly in having)


-- Q12. Display each employee's name, salary,
--      department number and the percentage
--      contribution of their salary to their
--      department's total salary expenditure.
--      Round the percentage to 2 decimal places.
select ename, sal, deptno, round(sal*100.0 / sum(sal) over(partition by deptno), 2) as sal_percentage from scott.emp;


-- Q13. Display employees who joined the company
--      before their respective managers.
select e.* from scott.emp e join scott.emp m on e.mgr = m.empno where e.hiredate < m.hiredate;


-- Q14. Display each employee's name, salary,
--      department number and the difference
--      between their salary and the preceding
--      employee's salary within their department.
--      Order by salary ASC, empno ASC.
select ename, sal, deptno, (sal-lag(sal) over(partition by deptno order by sal asc, empno asc)) as sal_difference from scott.emp e;

-- Q15. Display employees whose salary is
--      greater than their department's average
--      salary but less than the company's
--      average salary.
select e1.* from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno) and sal < (select avg(sal) from scott.emp);
-- alternatively
select * from (select *, avg(sal) over(partition by deptno) as dept_avg, avg(sal) over() as company_avg from scott.emp) as temp where sal > dept_avg and sal < company_avg;

-- Q16. Display the department names having
--      the highest number of employees.
--      Include ties.
select dname from(select d.dname, count(e.empno) as emp_count, dense_rank() over(order by count(e.empno) desc) as dr from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by d.dname) as temp where dr = 1;


-- Q17. Display employees who receive a
--      commission greater than the average
--      commission of employees receiving
--      a positive commission.
select * from scott.emp where comm > (select avg(comm) from scott.emp where comm > 0);


-- Q18. Display exactly the 3 most recently
--      hired employees from each department
--      (if available).
--      Break hiring date ties using empno ASC.
select * from(select *, row_number() over(partition by deptno order by hiredate desc, empno asc) as rn from scott.emp) as temp where rn <= 3;


-- Q19. Display managers whose salary is greater
--      than the average salary of the employees
--      directly reporting to them.
select m.* from scott.emp e join scott.emp m on e.mgr = m.empno group by m.empno having m.sal > avg(e.sal);


-- Q20. Display employees whose department
--      contains at least one CLERK but
--      does not contain any SALESMAN.
select * from scott.emp e where 'CLERK' =any (select job from scott.emp e1 where e.deptno = e1.deptno) and 'SALESMAN' <>all (select job from scott.emp e2 where e.deptno = e2.deptno);
