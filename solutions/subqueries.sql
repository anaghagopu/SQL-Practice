--1. Display employees earning more than SMITH.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL > (
        SELECT
            SAL
        FROM
            SCOTT.EMP
        WHERE
            ENAME = 'SMITH'
    );

--2. Display employees earning the same salary as JONES.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL = (
        SELECT
            SAL
        FROM
            SCOTT.EMP
        WHERE
            ENAME = 'JONES'
    );

--3. Display employees working in the same department as SCOTT.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO = (
        SELECT
            DEPTNO
        FROM
            SCOTT.EMP
        WHERE
            ENAME = 'SCOTT'
    );

--4. Display employees working in the same job as ALLEN.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    JOB = (
        SELECT
            JOB
        FROM
            SCOTT.EMP
        WHERE
            ENAME = 'ALLEN'
    );

--5. Display employees earning more than the average salary.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL > (
        SELECT
            AVG(SAL)
        FROM
            SCOTT.EMP
    );

--6. Display employees earning the maximum salary.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL = (
        SELECT
            MAX(SAL)
        FROM
            SCOTT.EMP
    );

--7. Display employees earning the minimum salary.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL = (
        SELECT
            MIN(SAL)
        FROM
            SCOTT.EMP
    );

--8. Display employees working in the department where KING works.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO = (
        SELECT
            DEPTNO
        FROM
            SCOTT.EMP
        WHERE
            ENAME = 'KING'
    );

--9. Display employees working in the same department as MILLER.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO = (
        SELECT
            DEPTNO
        FROM
            SCOTT.EMP
        WHERE
            ENAME = 'MILLER'
    );

--10. Display employees earning more than every CLERK.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL > ALL (
        SELECT
            SAL
        FROM
            SCOTT.EMP
        WHERE
            JOB = 'CLERK'
    );

--11. Display employees earning more than at least one MANAGER.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL > ANY (
        SELECT
            SAL
        FROM
            SCOTT.EMP
        WHERE
            JOB = 'MANAGER'
    );

--12. Display employees working in departments located in NEW YORK.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO IN (
        SELECT
            DEPTNO
        FROM
            SCOTT.DEPT
        WHERE
            LOC = 'NEW YORK'
    );

--13. Display employees working in the ACCOUNTING department.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    DEPTNO = (
        SELECT
            DEPTNO
        FROM
            SCOTT.DEPT
        WHERE
            DNAME = 'ACCOUNTING'
    );

--14. Display employees earning more than the average salary of department 20.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL > (
        SELECT
            AVG(SAL)
        FROM
            SCOTT.EMP
        WHERE
            DEPTNO = 20
    );

--15. Display employees earning the second-highest salary.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    SAL = (
        SELECT
            MAX(SAL)
        FROM
            SCOTT.EMP
        WHERE
            SAL < (
                SELECT
                    MAX(SAL)
                FROM
                    SCOTT.EMP
            )
    );

--16. Display employees earning the highest salary in each department.
SELECT
    *
FROM
    SCOTT.EMP E
WHERE
    SAL = (
        SELECT
            MAX(SAL)
        FROM
            SCOTT.EMP
        WHERE
            DEPTNO = E.DEPTNO
    );

--17. Display employees who earn more than their department's average salary.
SELECT
    *
FROM
    SCOTT.EMP E
WHERE
    SAL > (
        SELECT
            AVG(SAL)
        FROM
            SCOTT.EMP
        WHERE
            DEPTNO = E.DEPTNO
    ); 

--18. Display employees who have the same job as an employee working in department 10.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
    JOB IN (
        SELECT
            JOB
        FROM
            SCOTT.EMP
        WHERE
            DEPTNO = 10
    );

--19. Display department details where at least one employee is working.
SELECT
    *
FROM
    SCOTT.DEPT D
WHERE
    EXISTS (
        SELECT
            1
        FROM
            SCOTT.EMP E
        WHERE
            E.DEPTNO = D.DEPTNO
    );

--20. Display employees who earn more than SCOTT and work in the ACCOUNTING department.
SELECT
    *
FROM
    SCOTT.EMP
WHERE
        SAL > (
            SELECT
                SAL
            FROM
                SCOTT.EMP
            WHERE
                ENAME = 'SCOTT'
        )
    AND DEPTNO = (
        SELECT
            DEPTNO
        FROM
            SCOTT.DEPT
        WHERE
            DNAME = 'ACCOUNTING'
    );