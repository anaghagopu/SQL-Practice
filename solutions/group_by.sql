--1. Display the total number of employees in each department.
SELECT
    COUNT(*) AS COUNT_EMP,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO;

--2. Display the total salary paid in each department.
SELECT
    SUM(SAL) AS TOTAL_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO;

--3. Display the average salary of each department.
SELECT
    AVG(SAL) AS AVG_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO;

--4. Display the maximum salary in each department.
SELECT
    MAX(SAL) AS MAX_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO;

--5. Display the minimum salary in each department.
SELECT
    MIN(SAL) AS MIN_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO;

--6. Display the number of employees working in each job role.
SELECT
    COUNT(*) COUNT_EMP,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB;

--7. Display the total salary paid for each job role.
SELECT
    SUM(SAL) AS TOTAL_SAL,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB;

--8. Display the average salary for each job role.
SELECT
    AVG(SAL) AS AVG_SAL,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB;

--9. Display the maximum salary for each job role.
SELECT
    MAX(SAL) AS MAX_SAL,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB;

--10. Display the minimum salary for each job role.
SELECT
    MIN(SAL) AS MIN_SAL,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB;

--11. Display departments having more than three employees.
SELECT
    COUNT(*) AS COUNT_EMP,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO
HAVING
    COUNT(*) > 3;

--12. Display job roles having more than two employees.
SELECT
    COUNT(*) AS COUNT_EMP,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB
HAVING
    COUNT(*) > 2;

--13. Display departments whose total salary exceeds 9000.
SELECT
    SUM(SAL) AS TOTAL_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO
HAVING
    SUM(SAL) > 9000;

--14. Display job roles whose average salary is greater than 2000.
SELECT
    AVG(SAL) AS AVG_SAL,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB
HAVING
    AVG(SAL) > 2000;

--15. Display departments having an average salary greater than 2000.
SELECT
    AVG(SAL) AS AVG_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO
HAVING
    AVG(SAL) > 2000;

--16. Display the number of employees receiving commission in each department.
SELECT
    COUNT(*) AS COUNT_EMP,
    DEPTNO
FROM
    SCOTT.EMP
WHERE
    COMM IS NOT NULL
GROUP BY
    DEPTNO;

--17. Display the number of employees in each department whose salary is greater than 2000.
SELECT
    COUNT(*) AS COUNT_EMP,
    DEPTNO
FROM
    SCOTT.EMP
WHERE
    SAL > 2000
GROUP BY
    DEPTNO;

--18. Display the total salary paid for each department, excluding department 10.
SELECT
    SUM(SAL) AS TOTAL_SAL,
    DEPTNO
FROM
    SCOTT.EMP
WHERE
    DEPTNO <> 10
GROUP BY
    DEPTNO;

--19. Display departments having a maximum salary greater than 2500.
SELECT
    MAX(SAL) AS MAX_SAL,
    DEPTNO
FROM
    SCOTT.EMP
GROUP BY
    DEPTNO
HAVING
    MAX(SAL) > 2500;

--20. Display job roles having a minimum salary less than 1500.
SELECT
    MIN(SAL) AS MIN_SAL,
    JOB
FROM
    SCOTT.EMP
GROUP BY
    JOB
HAVING
    MIN(SAL) < 1500;