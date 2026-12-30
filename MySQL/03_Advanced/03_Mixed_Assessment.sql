-- ==========================================
-- MIXED SQL ASSESSMENT - SET 03
-- Schema: SCOTT
-- ==========================================

USE scott;

-- Q1. Display employees earning less than
--     the average salary of their own
--     department but more than the average
--     salary of their own job designation.
select e1.* from scott.emp e1 where e1.sal < (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno) and e1.sal > (select avg(e3.sal) from scott.emp e3 where e1.job = e3.job); -- correction


-- Q2. Display department names, employee count
--     and average salary.
--     Include departments having no employees.
--     Display 0 instead of NULL for average salary.
select * from(select dname, count(e.ename) as emp_count, coalesce(avg(e.sal), 0) as avg_sal from scott.dept d left join scott.emp e on e.deptno = d.deptno group by dname, d.deptno) as temp;


-- Q3. Display employees earning the third-lowest
--     distinct salary within their own department.
--     Include all tied employees.
select * from (select *, dense_rank() over(partition by deptno order by sal asc) as dr from scott.emp) as temp where dr = 3;


-- Q4. Display employees whose managers work
--     in a different department from them.
select e.* from scott.emp e join scott.emp m on e.mgr = m.empno where e.deptno <> m.deptno;


-- Q5. Display each employee's name, salary,
--     commission and total earnings.
--     Treat NULL commission as 0.
select ename, sal, coalesce(comm, 0) as comm, sal+coalesce(comm,0) as totoal_earnings from scott.emp e;


-- Q6. Display employees whose total earnings
--     (salary + commission) are greater than
--     the company's average total earnings.
--     Treat NULL commission as 0.
select e.ename, job, coalesce(comm, 0) as comm from scott.emp e where (e.sal+coalesce(e.comm, 0)) > (select avg(sal + coalesce(comm, 0)) from scott.emp e1);
-- correction

-- Q7. Display department names having the
--     second-highest distinct total salary
--     expenditure.
--     Include ties and exclude empty departments.
select * from(select d.dname, count(e.empno), dense_rank() over(order by count(e.empno) desc) as dr from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by dname, d.deptno) as temp where dr = 2;-- need correction

select * from ( select d.dname, sum(e.sal) as total_sal, dense_rank() over(order by sum(e.sal) desc) as dr from scott.emp e join scott.dept d on e.deptno = d.deptno group by d.deptno, d.dname) as temp where dr = 2; -- corrected

-- Q8. Display employees who earn more than
--     their respective managers but joined
--     the company after them.
select e.* from scott.emp e join scott.emp m on e.mgr = m.empno where e.sal > m.sal and e.hiredate > m.hiredate;


-- Q9. Display job designations in which
--     no employee receives a positive commission.
select distinct e1.job from scott.emp e1 where not exists (select 1 from scott.emp e2 where e1.job = e2.job and e2.comm > 0); -- unattempted


-- Q10. Display exactly the 2 lowest-paid
--      employees from each job designation
--      (if available).
--      Break salary ties using empno ASC.
select * from(select e.*, row_number() over(partition by job order by sal asc, empno asc) as rn from scott.emp e) as temp where rn <= 2;


-- Q11. Display each employee's name, salary
--      and the percentage contribution of
--      their salary to the company's total
--      salary expenditure.
--      Round to 2 decimal places.
select ename, sal, round((sal / (select sum(sal) from scott.emp))*100, 2) as percent_countribution from scott.emp; -- > important

-- Q12. Display employees whose salary is
--      at least 20% greater than the average
--      salary of their own department.
select * from scott.emp e1 where e1.sal >= (select avg(e2.sal)*1.2 from scott.emp e2 where e1.deptno = e2.deptno); -- logic was correct minor mistake
select avg(sal), deptno from scott.emp group by deptno;

-- Q13. Display employees earning more than
--      every other employee in their own
--      department.
--      Exclude employees tied for the highest salary.
select * from(select e.*, row_number() over(partition by deptno order by sal desc) as rn from scott.emp e) as temp where rn = 1; -- incorrect and also didn't understand the question


-- Q14. Display employees receiving a positive
--      commission greater than the average
--      positive commission in their own department.
select * from scott.emp e where coalesce(comm, 0) > (select avg(coalesce(comm, 0)) from scott.emp e1 where e.deptno = e1.deptno);
select * from scott.emp e where comm > (select avg(comm) from scott.emp e1 where e.deptno = e1.deptno); -- > i think this logic is correct because it's successfully avoiding the null value and 0 value commission here avg(comm) will increase both are wrong
select * from scott.emp e1 where e1.comm > 0 and e1.comm > ( select avg(e2.comm) from scott.emp e2 where e1.deptno = e2.deptno and e2.comm>0); 

-- Q15. Display department names containing
--      employees but having no employee
--      working as a MANAGER.
select dname from scott.dept d where d.deptno =any (select deptno from scott.emp e where e.job <> 'MANAGER' group by deptno); -- wrong

select dname from scott.dept d where exists ( select 1 from scott.emp e where e.deptno = d.deptno) and not exists ( select 1 from scott.emp e where e.deptno = d.deptno and e.job = 'MANAGER');


-- Q16. Display each employee's name, salary,
--      department number and the difference
--      between their salary and the highest
--      salary in their own department.
--      Calculate employee salary minus
--      department highest salary.
select ename, sal, deptno, (sal-(select max(sal) from scott.emp e2 where e1.deptno = e2.deptno)) as sal_diff from scott.emp e1;


-- Q17. Display managers who directly manage
--      employees belonging to at least
--      two different departments.
select m.* from scott.emp e join scott.emp m on e.mgr = m.empno group by m.empno where count(distinct e.deptno) >= 2;


-- Q18. Display the second-most-recent distinct
--      hiring date's employees from each department.
--      Include all employees sharing that date.
select * from scott.emp e where e.hiredate = (select hiredate from(select hiredate, dense_rank() over(order by hiredate desc) as dr from scott.emp) as temp where dr = 2);


-- Q19. Display each employee's name, salary,
--      department number and the cumulative
--      salary expenditure within their department
--      based on descending salary order.
--      Break salary ties using empno ASC.
select ename, sal, deptno, sum(sal) over(partition by deptno order by sal desc, empno asc) as cumulative_sal_expense from scott.emp;
select ename, sal, deptno, (select sum(sal) from scott.emp e2 where e1.deptno = e2.deptno) as cumulative_sal_expense from scott.emp e1 order by sal desc, empno asc;

-- Q20. Display employees earning more than
--      their department's average salary and
--      belonging to departments whose total
--      salary expenditure is greater than 9000.
select * from scott.emp e where e.sal > (select avg(sal) from scott.emp e1 where e.deptno = e1.deptno) and (select sum(sal) from scott.emp e2 where e.deptno = e2.deptno) > 9000;

---> need to correct later