-- ============================================
-- MySQL Subqueries Practice
-- Schema: SCOTT
-- Tables: EMP, DEPT, SALGRADE
-- Total Questions: 25
-- ============================================

USE scott;

-- Level 1: Single-Row Subqueries
-- ============================================

-- 1. Display employees earning more than SMITH.
select *
from scott.emp where
sal > (
    select sal
    from scott.emp
    where ename = 'SMITH'
);

-- 2. Display employees working in the same department as ALLEN, excluding ALLEN.
select *
from scott.emp
where deptno = (
    select deptno
    from scott.emp
    where ename = 'ALLEN'
) and ename <> 'ALLEN';

-- 3. Display employees hired after BLAKE.
select *
from scott.emp
where hiredate > (
    select hiredate
    from scott.emp
    where ename = 'BLAKE'
);

-- 4. Display employees having the same job as JONES but earning more than him.
select *
from scott.emp
where job = (
    select job
    from scott.emp
    where ename = 'JONES'
)
and sal > (
    select sal
    from scott.emp
    where ename = 'JONES'
);-- not got the output(expected)

-- 5. Display employees working in the department located in CHICAGO.
select *
from scott.emp
where deptno = (
    select deptno
    from scott.dept
    where loc = 'CHICAGO'
);

-- Level 2: Subqueries with Aggregate Functions
-- ============================================

-- 6. Display employees earning the highest salary.
select *
from scott.emp
where sal = (
    select max(sal)
    from scott.emp
);

-- 7. Display employees earning more than the company's average salary.
select *
from scott.emp
where sal > (
    select avg(sal)
    from scott.emp
);

-- 8. Display employees who joined the company first.
select *
from scott.emp
where hiredate = (
    select min(hiredate)
    from scott.emp
);

-- 9. Display employees earning more than the maximum salary of department 30.
select *
from scott.emp
where sal > (
    select max(sal)
    from scott.emp
    where deptno = 30
);

-- 10. Display employees earning the second-highest distinct salary without using LIMIT.
select * from scott.emp where sal = (select max(sal) from scott.emp where sal < (select max(sal) from scott.emp));

-- Level 3: Multiple-Row Subqueries
-- ============================================

-- 11. Display employees working in departments located in DALLAS or CHICAGO using IN.
select *
from scott.emp
where deptno
in (
    select deptno
    from scott.dept
    where loc
    in('DALLAS','CHICAGO')
);

-- 12. Display employees who are managers of at least one employee using IN.
select *
from scott.emp
where empno in (
    select mgr
    from scott.emp
);

-- 13. Display employees who are not managers of any employee using NOT IN.
-- Handle NULL values carefully.
select empno, ename, job, mgr, sal, deptno from scott.emp where empno not in (
    select mgr from scott.emp where mgr is not null
);

-- 14. Display employees earning more than at least one employee of department 20 using ANY.
select *
from scott.emp
where sal > any (
    select sal
    from scott.emp
    where deptno = 20
); -- need to verify(correct query)

-- 15. Display employees earning more than every employee of department 30 using ALL.
select * from scott.emp where sal > all (select sal from scott.emp where deptno = 30);

-- Level 4: Nested Subqueries
-- ============================================

-- 16. Display the department name of the highest-paid employee.
select dname from scott.dept where deptno = (
    select deptno from scott.emp where sal = (
        select max(sal) from scott.emp 
    )
);

-- 17. Display the location of SMITH's manager's department.
select loc from scott.dept where deptno = (
    select deptno from scott.emp where empno = (
        select mgr from scott.emp where ename = 'SMITH'
    )
); -- need to check(correct nested subquery)

-- 18. Display employees earning the third-highest distinct salary without using LIMIT.
select * from scott.emp where sal = (select max(sal) from scott.emp where sal < (select max(sal) from scott.emp where sal < (select max(sal) from scott.emp)));

-- Level 5: Correlated Subqueries
-- ============================================

-- 19. Display employees earning more than the average salary of their own department.
select e1.ename from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- 20. Display the highest-paid employees in each department. Include employees having tied salaries.
select e1.ename from scott.emp e1 where e1.sal = (select max(e2.sal) from scott.emp e2 where e1.deptno = e2.deptno);

-- 21. Display employees earning more than the average salary of their own job designation.
select e1.ename, e1.job from scott.emp e1 where e1.sal > (select avg(e2.sal) from scott.emp e2 where e1.job = e2.job);

-- Level 6: EXISTS and NOT EXISTS
-- ============================================

-- 22. Display departments having at least one employee using EXISTS.
select * from scott.dept d where EXISTS(
    select 1 from scott.emp e where d.deptno = e.deptno
);

-- 23. Display departments having no employees using NOT EXISTS.
select * from scott.dept d where not EXISTS(
    select 1 from scott.emp e where d.deptno = e.deptno
);

-- Level 7: Derived Tables (Subquery in FROM)
-- ============================================

-- 24. Display departments whose average salary exceeds the company's average salary.
-- Use a subquery in the FROM clause.
select deptno, avg_sal from( select deptno, avg(sal) as avg_sal from scott.emp group by deptno) as temp where avg_sal>(select avg(sal) from scott.emp);

-- 25. Display the department number and total
-- salary expenditure of the department(s) having the highest total salary expenditure.
-- Handle ties and avoid LIMIT.
select deptno, total_sal from (select e.deptno, sum(e.sal) as total_sal from scott.emp e group by deptno) as t where total_sal = (select max(total_sal) from (select sum(sal) as total_sal from scott.emp group by deptno) as t2);

-- ============================================
-- End of Subqueries Practice
-- ============================================
