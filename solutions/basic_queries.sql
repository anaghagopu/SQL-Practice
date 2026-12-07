--1. Display all the records from the EMP table.
SELECT
    *
FROM
    SCOTT.EMP;

--2. Display employee names and salaries.
SELECT
    ENAME,
    SAL
FROM
    SCOTT.EMP;

--3. Display employee name, job and hire date.
SELECT
    ENAME,
    JOB,
    HIREDATE
FROM
    SCOTT.EMP;

--4. Display unique job roles available in the EMP table.
SELECT DISTINCT
    JOB
FROM
    SCOTT.EMP;

--5. Display employee name and annual salary.
SELECT
    ENAME,
    SAL * 12 AS ANNUAL_SAL
FROM
    SCOTT.EMP;

--6. Display employee name and salary after a 10% increment.
SELECT
    ENAME,
    SAL + SAL * 0.1 AS INCREASED_SAL
FROM
    SCOTT.EMP;

--7. Display employee name and commission.
SELECT
    ENAME,
    COMM
FROM
    SCOTT.EMP;

--8. Display employee name and department number.
SELECT
    ENAME,
    DEPTNO
FROM
    SCOTT.EMP;

--9. Display employee name and salary with column aliases.
SELECT
    ENAME AS EMPLOYEE_NAME,
    SAL   AS MONTHLY_SAL
FROM
    SCOTT.EMP;

--10. Display employee name, salary and annual salary with suitable column aliases.
SELECT
    ENAME    AS EMPLOYEE_NAME,
    SAL      AS MONTHLY_SAL,
    SAL * 12 AS ANNUAL_SAL
FROM
    SCOTT.EMP;

--11. Display all department details.
SELECT
    *
FROM
    SCOTT.DEPT;

--12. Display unique department numbers from EMP.
SELECT DISTINCT
    DEPTNO
FROM
    SCOTT.EMP;

--13. Display employee name and salary after deducting 500.
SELECT
    ENAME,
    SAL - 500 AS DECREASED_SAL
FROM
    SCOTT.EMP;

--14. Display employee name and salary after adding a fixed bonus of 1000
SELECT
    ENAME,
    SAL + 1000 AS TOTAL_SAL
FROM
    SCOTT.EMP;

--15. Display employee name and job role in a single column.
SELECT
    ENAME
    || ' works as '
    || JOB AS EMPLOYEE_DETAILS
FROM
    SCOTT.EMP;
