--1. Display the total number of employees.
SELECT
    COUNT(*) AS TOTAL_EMP
FROM
    SCOTT.EMP;

--2. Display the total salary of all employees.
SELECT
    SUM(SAL) AS TOTAL_SAL
FROM
    SCOTT.EMP;

--3. Display the average salary of all employees.
SELECT
    AVG(SAL) AS AVG_SAL
FROM
    SCOTT.EMP;

--4. Display the highest salary in the EMP table.
SELECT
    MAX(SAL) AS MAX_SAL
FROM
    SCOTT.EMP;

--5. Display the lowest salary in the EMP table.
SELECT
    MIN(SAL) AS MIN_SAL
FROM
    SCOTT.EMP;

--6. Display the total number of employees receiving commission.
SELECT
    COUNT(*) AS EMP_WITH_COMM
FROM
    SCOTT.EMP
WHERE
    COMM IS NOT NULL;

--7. Display the number of employees not receiving commission.
SELECT
    COUNT(*) AS EMP_WITHOUT_COMM
FROM
    SCOTT.EMP
WHERE
    COMM IS NULL;

--8. Display the total number of unique job roles.
SELECT
    COUNT(DISTINCT JOB) AS UNIQUE_JOB
FROM
    SCOTT.EMP;

--9. Display the total number of unique department numbers.
SELECT
    COUNT(DISTINCT DEPTNO) AS UNIQUE_DEPTNO
FROM
    SCOTT.EMP;

--10. Display the average commission of employees.
SELECT
    AVG(COMM) AS AVG_COMM
FROM
    SCOTT.EMP;

--11. Display the total commission paid to employees.
SELECT
    SUM(COMM) AS TOTAL_COMM
FROM
    SCOTT.EMP;

--12. Display the total salary and total commission of all employees separately.
SELECT
    SUM(SAL)  AS TOTAL_SAL,
    SUM(COMM) AS TOTAL_COMM
FROM
    SCOTT.EMP;

--13. Display the average salary of employees earning at least 1000.
SELECT
    AVG(SAL) AS AVG_SAL
FROM
    SCOTT.EMP
WHERE
    SAL >= 1000;

--14. Display the difference between the highest and lowest salary.
SELECT
    MAX(SAL) - MIN(SAL) AS SAL_DIFFERENCE
FROM
    SCOTT.EMP;

--15. Display the total number of employees who have a manager assigned to them.
SELECT
    COUNT(MGR) AS TOTAL_EMP
FROM
    SCOTT.EMP;