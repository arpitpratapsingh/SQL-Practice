-- ============================================
-- MySQL Joins Practice
-- Schema: SCOTT
-- Tables: EMP, DEPT, SALGRADE
-- Total Questions: 25
-- ============================================

USE scott;

-- Level 1: INNER JOIN / EQUI JOIN
-- ============================================

-- 1. Display employee names and their department names.
select e.ename, d.dname from scott.emp e inner join scott.dept d on e.deptno = d.deptno;

-- 2. Display employee names, job designations, salaries,
--    department names and department locations.
select e.ename, e.job, e.sal, d.dname, d.loc from scott.emp e inner join scott.dept d on e.deptno = d.deptno;

-- 3. Display employee names and salaries of employees
--    working in the RESEARCH department.
select e.ename, e.sal from scott.emp e inner join scott.dept d on e.deptno = d.deptno where dname = 'RESEARCH';

-- 4. Display employee names, salaries and department names
--    of employees working in DALLAS and earning above 2000.
select e.ename, e.sal, d.dname from scott.emp e inner join scott.dept d on e.deptno = d.deptno where d.loc = 'DALLAS' and e.sal > 2000;

-- Level 2: OUTER JOINS
-- ============================================

-- 5. Display all employees and their department names,
--    including employees who are not assigned to a department.
--    Use LEFT JOIN.
select e.empno, e.ename, e.job, e.sal, d.dname from scott.emp e left join scott.dept d on e.deptno = d.deptno; 

-- 6. Display all departments and their employee names,
--    including departments having no employees.
--    Use LEFT JOIN.
select d.dname, e.ename from scott.dept d left join scott.emp e on e.deptno = d.deptno;

-- 7. Solve question 6 using RIGHT JOIN instead.
select d.dname, e.ename from scott.emp e right join scott.dept d on e.deptno = d.deptno order by d.dname, e.ename;

-- 8. Display departments that do not have any employees.
select d.deptno, d.dname from scott.dept d left join scott.emp e on d.deptno = e.deptno group by d.deptno, d.dname having count(e.empno) = 0;

-- 9. Display employees who do not have a matching department.
select e.empno, e.ename, e.deptno from scott.emp e left join scott.dept d on e.deptno = d.deptno where d.deptno is null;

-- 10. Display all employees and all departments,
--     including unmatched records from both tables.
--     Simulate FULL OUTER JOIN in MySQL.
select e.*, d.* from scott.emp e left join scott.dept d on e.deptno = d.deptno union select e.*, d.* from scott.emp e right join scott.dept d on e.deptno = d.deptno;

-- Level 3: CROSS JOIN and NATURAL JOIN
-- ============================================

-- 11. Display every possible combination of employee names
--     and department names using CROSS JOIN.
select e.*, d.* from scott.emp e cross join scott.dept d;

-- 12. Display employee names and department names
--     using NATURAL JOIN.
select e.ename, d.dname from scott.emp e natural join scott.dept d;

-- Level 4: SELF JOIN
-- ============================================

-- 13. Display employee names along with their manager names.
select e.ename as emp_name, m.ename as mgr_name from scott.emp e join scott.emp m on e.mgr = m.empno;

-- 14. Display all employee names along with their manager names,
--     including employees who do not have a manager.
select e.ename as emp_name, m.ename as mgr_name from scott.emp e left join scott.emp m on e.mgr = m.empno; 

-- 15. Display employee names, employee salaries,
--     manager names and manager salaries.
select e.ename as emp_name, e.sal as emp_sal, m.ename as mgr_name, m.sal as mgr_sal from scott.emp e join scott.emp m on e.mgr = m.empno; 

-- 16. Display employees who earn more than their managers.
select e.ename as emp, e.sal as emp_sal, m.ename as mgr_name, m.sal as mgr_sal from scott.emp e join scott.emp m on e.mgr = m.empno where e.sal > m.sal;

-- 17. Display unique pairs of different employees
--     working in the same department.
--     Avoid pairing an employee with themselves
--     and avoid reversed duplicate pairs.
select e1.ename, e2.ename, e1.deptno from scott.emp e1 join scott.emp e2 on e1.deptno = e2.deptno where e1.empno < e2.empno order by e1.deptno, e1.ename, e2.ename;

-- 18. Display manager names and the number of employees
--     directly reporting to each manager.
select m.ename, count(e.empno) from scott.emp e join scott.emp m on e.mgr = m.empno group by m.ename, m.empno;

-- Level 5: NON-EQUI JOIN
-- ============================================

-- 19. Display employee names, salaries and their salary grades.
select e.ename, e.sal, s.grade from scott.emp e inner join scott.salgrade s on e.sal between s.losal and s.hisal;

-- 20. Display employee names, salaries and salary grades
--     of employees belonging to salary grade 4 or 5.
select e.ename as emp_name, e.sal as emp_sal, s.grade as sal_grade from scott.emp e inner join scott.salgrade s on e.sal between s.losal and s.hisal and s.grade in(4, 5);

-- Level 6: Joining Multiple Tables
-- ============================================

-- 21. Display employee names, department names,
--     department locations, salaries and salary grades.
select e.ename, d.dname, d.loc, e.sal, s.grade from scott.emp e inner join scott.dept d on e.deptno = d.deptno inner join scott.salgrade s on e.sal between s.losal and s.hisal;

-- 22. Display employee names, their manager names,
--     employee department names and manager department names.
select e.ename as emp_name, m.ename as mgr_name, d1.dname as emp_dept, d2.dname as mgr_dept from scott.emp e join scott.emp m on e.mgr = m.empno inner join scott.dept d1 on e.deptno = d1.deptno inner join scott.dept d2 on m.deptno = d2.deptno;

-- Level 7: Joins with Aggregate Functions
-- ============================================

-- 23. Display all department names and their employee counts.
--     Include departments having zero employees.
select d.dname, count(e.empno) from scott.dept d left join scott.emp e on d.deptno = e.deptno group by d.deptno, d.dname order by d.deptno;
-- or
SELECT d.dname,
       COUNT(e.empno) AS emp_count
FROM scott.dept d
LEFT JOIN scott.emp e
    ON d.deptno = e.deptno
GROUP BY d.deptno, d.dname
ORDER BY d.deptno;

-- 24. Display department names and their average salaries.
--     Include only departments whose average salary exceeds 2000.
select d.dname, round(avg(e.sal),2) as avg_sal from scott.dept d inner join scott.emp e on d.deptno = e.deptno group by d.dname having avg(e.sal) > 2000;

-- 25. Display all salary grades, employee counts,
--     minimum salaries, maximum salaries and average salaries.
--     Include salary grades having no employees.
--     Round average salaries to two decimal places
--     and sort by salary grade in ascending order.
select s.grade as sal_grade, count(e.empno) as emp_count, min(e.sal) as min_sal, max(e.sal) as max_sal, round(avg(e.sal),2) as avg_sal from scott.salgrade s left join scott.emp e on e.sal between s.losal and s.hisal group by s.grade, s.losal, s.hisal order by s.grade asc;

-- ============================================
-- End of Joins Practice
-- ============================================