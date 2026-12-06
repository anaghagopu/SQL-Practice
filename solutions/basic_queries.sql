--Display all the records from the EMP table.
SELECT
    *
FROM
    SCOTT.EMP;

--Display employee names and salaries.
SELECT
    ENAME,
    SAL
FROM
    SCOTT.EMP;

--Display employee name, job and hire date.
SELECT
    ENAME,
    JOB,
    HIREDATE
FROM
    SCOTT.EMP;

--Display unique job roles available in the EMP table.
SELECT DISTINCT
    JOB
FROM
    SCOTT.EMP;

--Display employee name and annual salary.
SELECT
    ENAME,
    SAL * 12 AS ANNUAL_SAL
FROM
    SCOTT.EMP;

--Display employee name and salary after a 10% increment.
SELECT
    ENAME,
    SAL + SAL * 0.1 AS INCREASED_SAL
FROM
    SCOTT.EMP;

--Display employee name and commission.
SELECT
    ENAME,
    COMM
FROM
    SCOTT.EMP;

--Display employee name and department number.
SELECT
    ENAME,
    DEPTNO
FROM
    SCOTT.EMP;

--Display employee name and salary with column aliases.
SELECT
    ENAME AS EMPLOYEE_NAME,
    SAL   AS MONTHLY_SAL
FROM
    SCOTT.EMP;

--Display employee name, salary and annual salary with suitable column aliases.
SELECT
    ENAME    AS EMPLOYEE_NAME,
    SAL      AS MONTHLY_SAL,
    SAL * 12 AS ANNUAL_SAL
FROM
    SCOTT.EMP;

--Display all department details.
SELECT
    *
FROM
    SCOTT.DEPT;

--Display unique department numbers from EMP.
SELECT DISTINCT
    DEPTNO
FROM
    SCOTT.EMP;

--Display employee name and salary after deducting 500.
SELECT
    ENAME,
    SAL - 500 AS DECREASED_SAL
FROM
    SCOTT.EMP;

-- Display employee name and salary after adding a fixed bonus of 1000
SELECT
    ENAME,
    SAL + 1000 AS TOTAL_SAL
FROM
    SCOTT.EMP;

--Display employee name and job role in a single column.
SELECT
    ENAME
    || ' works as '
    || JOB AS EMPLOYEE_DETAILS
FROM
    SCOTT.EMP;
