-- ==========================================
-- THREE-VALUED LOGIC AND NULL HANDLING
-- SET 01: FUNDAMENTALS
-- ==========================================

-- Q1. NULL > 0
unknown

-- Q2. NULL = NULL
unknown

-- Q3. NULL <> 0
unknown

-- Q4. NULL IS NULL
true

-- Q5. NOT (NULL > 0)
unknown

-- Q6. NULL > 0 OR TRUE
true

-- Q7. NULL > 0 AND FALSE
false

-- Q8. NULL > 0 OR FALSE
unknown

-- Q9. NULL > 0 AND TRUE
unknown

-- Q10. COALESCE(NULL, 0) <= 0
true

-- Q11. NOT (NULL = NULL)
unknown

-- Q12. NULL IS NOT NULL
false

-- Q13. NOT (NULL > 0 AND FALSE)
true

-- Q14. NOT (NULL > 0 OR TRUE)
false

-- Q15. NULL > 0 AND NULL < 100
unknown

-- ==========================================
-- THREE-VALUED LOGIC AND NULL HANDLING
-- SET 02: COMBINED LOGICAL EXPRESSIONS
-- ==========================================

-- Q1. UNKNOWN AND FALSE
false

-- Q2. UNKNOWN OR TRUE
true

-- Q3. NOT (UNKNOWN AND FALSE)
true

-- Q4. NOT (UNKNOWN OR TRUE)
false

-- Q5. (NULL = 10) OR (10 > 5)
true

-- Q6. (NULL = 10) AND (10 < 5)
false

-- Q7. NOT (NULL = 10 OR 10 < 5)
unknown

-- Q8. NOT (NULL = 10 AND 10 > 5)
unknown

-- Q9. (UNKNOWN AND FALSE) OR TRUE
true

-- Q10. (UNKNOWN OR TRUE) AND FALSE
false

-- Q11. (UNKNOWN OR FALSE) AND TRUE
UNKNOWN

-- Q12. NOT (UNKNOWN AND TRUE) OR TRUE
true

-- ==========================================
-- THREE-VALUED LOGIC AND NULL HANDLING
-- SET 03: PRACTICAL APPLICATION
-- ==========================================

USE scott;

-- Q1. Display employees whose commission
--     is either NULL or zero.
select * from scott.emp e where e.comm = 0 or e.comm is null;

-- Q2. Display employees who do not receive
--     a positive commission.
--     Include employees with NULL commission.
select * from scott.emp e where e.comm <=0 or e.comm is null;

-- Q3. Display employees whose commission
--     is known but is not positive.
select * from scott.emp e where e.comm <=0;

-- Q4. Display employees who either receive
--     a positive commission or earn a
--     salary greater than 2000.
select * from scott.emp e where exists (select 1 from scott.emp e1 where e1.sal = 800); -- for understaning purpose
select * from scott.emp e where exists (select 1 from scott.emp e1 where e1.comm > 0 or e1.sal > 2000); -- for understaning purpose
select * from scott.emp e where exists (select 1 from scott.emp e1 where e.empno = e1.empno and (e.comm > 0 or e.sal > 2000));---> this is correct
select * from scott.emp e where exists (select 1 from scott.emp e1 where e.empno = e1.empno and e1.comm > 0 or e1.sal > 2000);  -- for understaning purpose
select * from scott.emp e where exists (select 1 from scott.emp e1 where e.empno = e1.empno and (e1.comm > 0 or e1.sal > 2000)); ---> this is correct

-- Q5. Display employees whose commission
--     is greater than the company's average
--     positive commission.
select * from scott.emp e where e.comm > (select avg(e1.comm) from scott.emp e1 where e1.comm >0);

-- Q6. Display departments containing employees
--     where every employee has a non-NULL
--     commission.
select d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno) and not exists (select 1 from scott.emp e where e.deptno = d.deptno and e.comm is null);

-- Q7. Display departments containing employees
--     where every employee receives a positive
--     commission.
select distinct deptno from scott.emp e where not exists (select 1 from scott.emp e1 where e1.deptno = e.deptno and (e1.comm <=0 or e1.comm is null));
select d.deptno from scott.dept d where exists (select 1 from scott.emp e where e.deptno = d.deptno) and not exists (select 1 from scott.emp e1 where d.deptno = e1.deptno and (e1.comm <=0 or e1.comm is null));

-- Q8. Display employees whose commission
--     is greater than or equal to the average
--     commission of their own department.
--     Treat NULL commission as zero on both
--     sides of the comparison.
select * from scott.emp e where COALESCE(e.comm, 0) >= (select avg(COALESCE(e1.comm, 0)) from scott.emp e1 where e.deptno = e1.deptno); ---> need repeatation