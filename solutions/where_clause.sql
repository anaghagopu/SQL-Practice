--1. Display employees working in department 10.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO = 10;

--2. Display employees earning more than 2000.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL > 2000;

--3. Display employees earning less than 1000.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL < 1000;

--4. Display employees whose job is MANAGER.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    JOB = 'MANAGER';

--5. Display employees who joined after 1981.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    HIREDATE > DATE '1981-12-31';

--6. Display employees earning between 1000 and 3000.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL BETWEEN 1000 AND 3000;

--7. Display employees working in department 10 or 20.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO IN ( 10, 20 );

--8. Display employees who are not working in department 30.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO <> 30;

--9. Display employees whose names start with 'S'.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    ENAME LIKE 'S%';

--10. Display employees whose names end with 'S'.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    ENAME LIKE '%S';

--11. Display employees whose names contain 'A'.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    ENAME LIKE '%A%';

--12. Display employees whose names have exactly five characters.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    ENAME LIKE '_____';

--13. Display employees who do not receive commission.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    COMM IS NULL;

--14. Display employees who receive commission.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    COMM IS NOT NULL;

--15. Display employees earning more than 2000 and working in department 20.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
        SAL > 2000
    AND DEPTNO = 20;

--16. Display employees working as CLERK or ANALYST.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    JOB IN ( 'CLERK', 'ANALYST' );

--17. Display employees who joined between 1981 and 1982.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    HIREDATE BETWEEN DATE '1981-01-01' AND DATE '1982-12-31';

--18. Display employees whose salary is not between 1000 and 3000.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL NOT BETWEEN 1000 AND 3000;

--19. Display employees whose manager ID is NULL.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    MGR IS NULL;

--20. Display employees whose names start with either 'A' or 'S'.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    ENAME LIKE 'A%' OR ENAME LIKE 'S%';
