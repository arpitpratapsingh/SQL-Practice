-- SCOTT User Questions (EMP, DEPT, SALGRADE)


-- ===== Joins and Grouping =====

-- Q1. Display each employee's name and work location.
select e.ename,d.loc from scott.emp e inner join scott.dept d on e.deptno = d.deptno;
-- Q2. Display the name, salary and location of employees earning more than 2000.
select e.ename, d.loc, e.sal from scott.emp e inner join scott.dept d on e.deptno = d.deptno where e.sal > 2000;
-- Q3. Display the name, job and department name of all salesmen and managers.
select e.ename, e.job, d.dname from scott.emp e inner join scott.dept d on e.deptno = d.deptno where job = 'SALESMAN' or job = 'MANAGER';
-- Q4. Display all employee details along with their location.
select e.ename, d.loc from scott.emp e inner join scott.dept d where e.deptno = d.deptno;
-- Q5. Display all department details along with employee names.
select d.*, e.ename from scott.dept d inner join scott.emp e where e.deptno = d.deptno;
-- Q6. Display the name, hire date and location of employees hired in 1981.
select e.ename, e.hiredate, d.loc from scott.emp e inner join scott.dept d on d.deptno = e.deptno where extract(year from hiredate) = '1981';
-- Q7. Display the names and locations of employees working in Chicago or New York.
select e.ename, d.loc from scott.emp e inner join scott.dept d on e.deptno = d.deptno where d.loc = 'CHICAGO' or d.loc = 'NEW YORK';
-- Q8. Display each employee's name, department number and location.
select e.ename, d.deptno, d.loc from scott.emp e inner join scott.dept d on e.deptno = d.deptno;
-- Q9. Display employee and department details, excluding those in Chicago and Dallas.
select e.ename, d.* from scott.emp e inner join scott.dept d on e.deptno = d.deptno where d.loc <> 'CHICAGO' and d.loc <> 'DALLAS';
-- Q10. Find the number of employees working in each location.
select d.loc, count(e.empno) from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by d.loc;
-- Q11. Find the number of employees in each location, ordered by count in descending order.
select d.loc, count(e.empno) as emp_count from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by d.deptno order by count(e.empno) desc;
-- Q12. Find the total salary paid in each location.
select d.loc, sum(e.sal) from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by d.deptno order by sum(e.sal);
-- Q13. Display each employee's name, salary and salary grade.
select e.ename, e.sal, s.grade from scott.emp e inner join scott.dept d on e.deptno = d.deptno inner join scott.salgrade s on e.sal between losal and hisal;
-- Q14. Display each employee's name, salary, salary grade and location.
select e.ename, e.sal, s.grade, d.loc from scott.emp e inner join scott.dept d on e.deptno = d.deptno inner join scott.salgrade s on e.sal between losal and hisal;

-- ===== Subqueries =====

-- Q15. Find the shortest employee name.
select e1.ename from scott.emp e1 where length(e1.ename) = (select min(length(e2.ename)) from scott.emp e2);
-- Q16. Find the longest employee name.
select e1.ename from scott.emp e1 where length(e1.ename) = (select max(length(e2.ename)) from scott.emp e2);
-- Q17. Find the details of the most recently hired employee.
select e.ename, e.hiredate from scott.emp e where hiredate = (select min(hiredate) from scott.emp);

-- ===== Self Joins =====

-- Q18. Display each employee's name and salary with their manager's name and salary.
select e.ename, e.sal, m.ename, m.sal from scott.emp e join scott.emp m on e.mgr = m.empno;
-- Q19. Display each employee's name and job with their manager's name and job.
select e.ename, e.job, m.ename, m.job from scott.emp e join scott.emp m on e.mgr = m.empno;
-- Q20. Display each employee's name and department number with their manager's name and department number.
select e.ename, e.deptno, m.ename, e.deptno from scott.emp e join scott.emp m on e.mgr = m.empno;
-- Q21. Display each employee's name, salary and job with their manager's name, salary and job.
select e.ename, e.sal, e.job, m.ename, m.sal, m.job from scott.emp e join scott.emp m on e.mgr = m.empno;
-- Q22. Find employees who earn more than their managers, showing both names and salaries.
select e.ename, e.sal, m.ename, m.sal from scott.emp e join scott.emp m on e.mgr = m.empno where e.sal > m.sal;
-- Q23. Display the names and jobs of employees and their managers, where the manager's job is MANAGER.
select e.ename, e.job, m.ename, m.job from scott.emp e join scott.emp m on e.mgr = m.empno  where m.job = 'MANAGER';
-- Q24. Find the number of employees reporting to each manager.

-- Q25. Display each employee's name and location with their manager's name and location.
select e.ename as emp_loc, d1.loc as emp_loc, m.ename as mgr_name, d2.loc as mgr_loc from scott.emp e join scott.emp m on e.mgr = m.empno inner join scott.dept d1 on e.deptno = d1.deptno inner join scott.dept d2 on m.deptno = d2.deptno;
-- Q26. Display the name, salary and grade of each employee and their manager.
select e.ename as emp_name, e.sal as emp_sal, s1.grade as emp_salgrade, m.ename as mgr_sal, m.sal as mgr_sal, s2.grade as mgr_salgrade from scott.emp e join scott.emp m on e.mgr = m.empno inner join scott.salgrade s1 on e.sal between s1.losal and s1.hisal inner join scott.salgrade s2 on m.sal between s2.losal and s2.hisal;
-- Q27. Display the name, salary, grade and location of each employee and their manager.
select e.ename as emp_name, e.sal, s1.grade, d1.loc, m.ename as mgr_name, m.sal, s2.grade, d2.loc from scott.emp e join scott.emp m on e.mgr = m.empno inner join scott.salgrade s1 on e.sal between s1.losal and s1.hisal inner join scott.dept d1 on e.deptno = d1.deptno inner join scott.salgrade s2 on m.sal between s2.losal and s2.hisal inner join scott.dept d2 on d2.deptno = m.deptno;
-- Q28. Display each employee's name, their manager's name and their manager's manager's name.
select e.ename, m.ename, mm.ename from scott.emp e join scott.emp m on e.mgr = m.empno join scott.emp mm on m.mgr = mm.empno;
-- Q29. Display the name, salary and grade of each employee, their manager and their manager's manager.
select e.ename, e.sal, s1.grade, m.ename, m.sal, s2.grade, mm.ename, mm.sal, s3.grade from scott.emp e join scott.emp m on e.mgr = m.empno join scott.emp mm on m.mgr = mm.empno inner join scott.salgrade s1 on e.sal between s1.losal and s1.hisal inner join scott.salgrade s2 on m.sal between s2.losal and s2.hisal inner join scott.salgrade s3 on mm.sal between s3.losal and s3.hisal;

-- Q30. Find duplicate salaries without using GROUP BY.


-- ===== Ranking (DENSE_RANK) =====

-- Q31. Find the 3rd highest salary.
select ename, sal from(select ename, sal, DENSE_RANK() over (order by sal desc) as dr from scott.emp) as temp where dr = 3;
-- Q32. Find the 4th lowest salary.
select ename, sal from( select ename, sal, DENSE_RANK() over (order by sal asc) as dr from scott.emp) as temp where dr = 4;
-- Q33. Find the 2nd, 4th and 5th highest salaries.
select ename, sal, dr as sal_rank from(select ename, sal, DENSE_RANK() over(order by sal desc) as dr from scott.emp) as temp where dr in(2,4,5);
-- Q34. Find the details of employees earning the 3rd or 5th highest salary.
select * from(select ename, sal, DENSE_RANK() over(order by sal desc) as dr from scott.emp) as temp where dr in (3,5);
-- Q35. Find the details of employees earning the 2nd or 5th lowest salary.
select * from (select e.*, DENSE_RANK() over(order by sal asc) as dr from scott.emp e) as temp where dr in(2,3);
-- Q36. Find the top 3 highest salaries.
select sal, dr from(select e.*, DENSE_RANK() over(order by sal desc) as dr from scott.emp e) as temp where dr <= 3;
-- Q37. Find the 3 lowest salaries.
select sal, dr from(select e.*, DENSE_RANK() over(order by sal asc) as dr from scott.emp e) as temp where dr <= 3;
-- Q38. Find the details of employees earning the top 3 salaries.
select * from(select e.*, DENSE_RANK() over(order by sal desc) as dr from scott.emp e) as temp where dr <= 3;
-- Q39. Find the maximum salary for each job.
select sal, job from (select sal, job, DENSE_RANK() over(partition by job order by sal desc) as job_rank from scott.emp) as temp where job_rank = 1;
select max_sal, job from(select max(sal) as max_sal, e.job from scott.emp e group by job) as temp;

-- Q40. Find the maximum salary in each department.
select deptno, sal from (select deptno, sal, DENSE_RANK() over(partition by deptno order by sal desc) as dr from scott.emp) as temp where dr = 1;
-- Q41. Find the 2nd highest salary in each department.
select deptno, sal from(select deptno, sal, DENSE_RANK() over(partition by deptno order by sal desc) as dr from scott.emp) as temp where dr = 2;
-- Q42. Find the 2nd highest salary for each job.
select job, sal from(select job, sal, DENSE_RANK() over(partition by job order by sal desc) as dr from scott.emp) as temp where dr = 2;

-- ===== Highest and Lowest Counts =====

-- Q43. Find the location with the most employees.
select deptno, loc from(select e.deptno, d.loc, count(e.empno), DENSE_RANK() over(order by count(e.empno) desc) as dr from scott.emp e inner join scott.dept d on d.deptno = e.deptno group by e.deptno) as temp where dr = 1;
select d.deptno, d.loc, count(e.empno) from scott.emp e join scott.dept d on e.deptno = d.deptno group by e.deptno having count(e.empno) >=all (select count(*) from scott.emp group by deptno);
select d.deptno, d.loc from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by e.deptno order by count(e.empno) desc limit 1;
-- Q44. Find the location with the fewest employees.
select loc, deptno from(select d.loc, d.deptno, count(e.empno), DENSE_RANK() over(order by count(e.empno) asc) as dr from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by e.deptno) as temp where dr = 1;
-- Q45. Find the manager with the most employees reporting to them.
select ename, no_of_emp from(select m.ename, count(e.empno) as no_of_emp, DENSE_RANK() over(order by count(e.empno) desc) as dr from scott.emp e join scott.emp m on e.mgr = m.empno group by m.empno) as temp where dr = 1;
-- Q46. Find the managers with at least 3 employees reporting to them.
select m.ename, count(e.empno) from scott.emp e join scott.emp m on e.mgr = m.empno group by m.ename, m.empno having count(e.empno) >=3;
-- Q47. Find the top 2 locations by number of employees.
select loc, no_of_emp from(select d.loc, count(e.empno) as no_of_emp, DENSE_RANK() over(order by count(e.empno) desc) as dr from scott.emp e inner join scott.dept d on e.deptno = d.deptno group by d.loc) as temp where dr <=2;
-- Q48. Find the job with the most employees.
select job, emp_num from(select job, count(empno) as emp_num, DENSE_RANK() over(order by count(empno) desc) as dr from scott.emp group by job) as temp where dr = 1;
-- Q49. Find the job with the fewest employees.
select job, emp_num from( select job, count(empno) as emp_num, DENSE_RANK() over(order by count(empno) asc) as dr from scott.emp group by job) as temp where dr = 1;

