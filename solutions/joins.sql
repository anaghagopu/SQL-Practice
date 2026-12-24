--1. Display employee name and department name.
SELECT
    E.ENAME,
    D.DNAME
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--2. Display employee name, job and department location.
SELECT
    E.ENAME,
    E.JOB,
    D.LOC
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--3. Display employee name, salary and department name.
SELECT
    E.ENAME,
    E.SAL,
    D.DNAME
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--4. Display all employee details along with department details.
SELECT
    E.*,
    D.*
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--5. Display employee name and their manager's name.
SELECT
    E1.ENAME,
    E2.ENAME
FROM
         SCOTT.EMP E1
    JOIN SCOTT.EMP E2 ON E1.MGR = E2.EMPNO;

--6. Display employee name, manager name and manager's job.
SELECT
    E1.ENAME,
    E2.ENAME,
    E2.JOB
FROM
         SCOTT.EMP E1
    JOIN SCOTT.EMP E2 ON E1.MGR = E2.EMPNO;

--7. Display employees working in NEW YORK.
SELECT
    E.ENAME
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO
WHERE
    D.LOC = 'NEW YORK';

--8. Display employees working in the ACCOUNTING department.
SELECT
    E.ENAME
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO
WHERE
    D.DNAME = 'ACCOUNTING';

--9. Display department names and employees working in them.
SELECT
    D.DNAME,
    E.ENAME
FROM
         SCOTT.DEPT D
    JOIN SCOTT.EMP E ON D.DEPTNO = E.DEPTNO;

--10. Display all employees, including those without a matching department.
SELECT
    E.*,
    D.*
FROM
    SCOTT.EMP  E
    LEFT JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--11. Display all departments, including those without employees.
SELECT
    D.*,
    E.*
FROM
    SCOTT.EMP  E
    RIGHT JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--12. Display employee name, department name and department number.
SELECT
    E.ENAME,
    D.DNAME,
    D.DEPTNO
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--13. Display employees working in DALLAS.
SELECT
    E.ENAME
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO
WHERE
    D.LOC = 'DALLAS';

--14. Display employee name, manager name and department name.
SELECT
    E1.ENAME,
    E2.ENAME,
    D.DNAME
FROM
         SCOTT.EMP E1
    JOIN SCOTT.EMP  E2 ON E1.MGR = E2.EMPNO
    JOIN SCOTT.DEPT D ON E1.DEPTNO = D.DEPTNO;

--15. Display employees working in the same department as their managers.
SELECT
    E1.ENAME
FROM
         SCOTT.EMP E1
    JOIN SCOTT.EMP E2 ON E1.MGR = E2.EMPNO
WHERE
    E1.DEPTNO = E2.DEPTNO;

--16. Display employee names and their department locations.
SELECT
    E.ENAME,
    D.LOC
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--17. Display employees who earn more than their managers.
SELECT
    E1.ENAME
FROM
         SCOTT.EMP E1
    JOIN SCOTT.EMP E2 ON E1.MGR = E2.EMPNO
WHERE
    E1.SAL > E2.SAL;

--18. Display employee name, job, department name and location.
SELECT
    E.ENAME,
    E.JOB,
    D.DNAME,
    D.LOC
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;

--19. Display employees who work in the same department and have the same job as their managers.
SELECT
    E1.ENAME
FROM
         SCOTT.EMP E1
    JOIN SCOTT.EMP E2 ON E1.MGR = E2.EMPNO
WHERE
        E1.DEPTNO = E2.DEPTNO
    AND E1.JOB = E2.JOB;

--20. Display employee name, salary, department name and location.
SELECT
    E.ENAME,
    E.SAL,
    D.DNAME,
    D.LOC
FROM
         SCOTT.EMP E
    JOIN SCOTT.DEPT D ON E.DEPTNO = D.DEPTNO;