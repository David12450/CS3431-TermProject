
-- RENAMING RELATIONS

--employees who make more money than their manager
SELECT  E1.ename, D.dname,E1.sal, E2.ename, E2.sal as manager_sal
FROM    Emp E1
JOIN    Dept D ON E1.dno = D.dno
JOIN    Emp E2 ON D.mgr = E2.ssn
WHERE   E1.sal > E2.sal;

-- Employees who earn the same sal,
SELECT  E1.ssn, E1.ename, E1.sal, E2.ssn, E2.ename, E2.sal
FROM      Emp E1, Emp  E2
WHERE    E1.sal = E2.sal AND E1.ssn<>E2.ssn;
--we get each pair twice

-- Employees who earn the same sal,
SELECT  E1.ssn, E1.ename, E1.sal, E2.ssn, E2.ename, E2.sal
FROM      Emp E1, Emp  E2
WHERE    E1.sal = E2.sal AND E1.ssn < E2.ssn;
--we get each pair once

--the employees who work on the same project as their manager
SELECT   E1.ename, D.dname, E2.ename as manager, PE1.proj_id, PE2.proj_id,P.ptitle
FROM     Emp  E1, Dept D, Emp  E2, ProjectEmp  PE1, ProjectEmp  PE2, Proj  P
WHERE    E1.dno = D.dno AND PE1.ssn = E1.ssn AND PE2.ssn = E2.ssn
         AND P.proj_id = PE1.proj_id
	     AND D.mgr = E2.ssn AND E1.ssn <> E2.ssn
         AND PE1.proj_id = PE2.proj_id;

---------------------------------------------------------
-- conditions on dates and strings
SELECT  *
FROM 	Emp, Dept, ProjectEmp, Proj
WHERE   Emp.dno = Dept.dno AND Emp.ssn = ProjectEmp.ssn AND ProjectEmp.proj_id = Proj.proj_id AND
		 ename >'J' AND sal < 70000
         AND Proj.startdate> to_date('01/01/2017','MM/DD/YYYY')
         AND ptitle LIKE '%Software' AND ename <>'Mary';

SELECT  *
FROM 	Emp
JOIN    Dept ON Emp.dno = Dept.dno
JOIN    ProjectEmp ON  Emp.ssn = ProjectEmp.ssn
JOIN    Proj ON ProjectEmp.proj_id = Proj.proj_id
WHERE   ename >'J' AND sal < 70000
         AND Proj.startdate> to_date('01/01/2017','MM/DD/YYYY')
         AND ptitle LIKE '%Software' AND ename <>'Mary';

-- querying for NULL values
SELECT ename, sal
FROM    Emp
WHERE  sal<=50000 OR sal>50000 OR sal is NULL;

-- ordering
SELECT *
FROM    Emp
WHERE  sal<=50000
ORDER BY dno, sal desc, ename;

SELECT *
FROM    Emp
WHERE  sal<=50000 OR sal IS NULL
ORDER BY sal desc NULLS FIRST, ename;

------------------------------
--- SET OPERATIONS
------------------------------

-- Union
(SELECT  ename FROM Emp, Dept
 WHERE Emp.dno=Dept.dno  AND dname = 'Purchasing')
UNION
(SELECT  ename FROM Emp, Dept
 WHERE Emp.dno=Dept.dno  AND dname ='HR');
 -- eliminates duplicates in the results
 --OR
SELECT  ename
FROM Emp, Dept
WHERE Emp.dno=Dept.dno  AND (dname = 'Purchasing' OR dname='HR');
--have duplicates

-- intersection
(SELECT  ename FROM Emp, Dept
 WHERE Emp.dno=Dept.dno  AND dname = 'Purchasing')
INTERSECT
(SELECT  ename FROM Emp, Dept
 WHERE Emp.dno=Dept.dno  AND dname ='HR');

-- the following won't work ; won't return any results
SELECT  ename,dname
FROM Emp, Dept
WHERE Emp.dno=Dept.dno  AND (dname = 'Purchasing' AND dname='HR');
-- no results

--NOT all systems support intersect operator. Alternative query for intersect.
SELECT  E1.ssn,E1.ename
FROM Emp E1, emp E2
WHERE E1.ssn = E2.ssn AND E1.dno = 111 AND E2.dno=888;

-- difference
(SELECT  ename FROM Emp, Dept
 WHERE Emp.dno=Dept.dno  AND dname = 'Purchasing')
EXCEPT
(SELECT  ename FROM Emp, Dept
 WHERE Emp.dno=Dept.dno  AND dname ='HR');


---------------------------------------
--AGGREGATION
---------------------------------------

-- When there is grouping aggregate functions applied to attribute value in each group.
SELECT Dept.dno, SUM(sal) as totalSal, COUNT(ssn) as cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Dept.dno;

--------
SELECT Dept.dno, SUM(sal) as totalSal, COUNT(ssn) as cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Dept.dno
HAVING COUNT(ssn)>1;
--------------------------

/* “SELECT” attributes must appear in GROUP BY attributes*/

/* Following won't run on PostgreSQL */
SELECT dname, Emp.dno,SUM(sal) AS total, COUNT(ssn) AS cnt
FROM  Emp
JOIN  Dept ON Emp.dno = Dept.dno
GROUP BY Emp.dno;

SELECT dname, SUM(sal) AS total, COUNT(ssn) AS cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Emp.dno;

SELECT Dept.dno, SUM(sal) AS total, COUNT(ssn) AS cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Emp.dno;

/* Following will run successfully on PostgreSQL */

SELECT Dept.dno, SUM(sal) AS total, COUNT(ssn) AS cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Dept.dno;

SELECT dname, Dept.dno, SUM(sal) AS total, COUNT(ssn) AS cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Dept.dno;

SELECT dname, SUM(sal) AS total, COUNT(ssn) AS cnt
FROM   Emp
JOIN   Dept ON Emp.dno = Dept.dno
GROUP BY Dept.dno;

SELECT Emp.dno, dname, SUM(sal) AS total, COUNT(ssn) AS cnt
FROM   Emp
JOIN   Dept ON  Emp.dno = Dept.dno
GROUP BY Emp.dno, dname;

/* “SELECT” attributes must appear in GROUP BY attributes*/

/* Following won't run on PostgreSQL */
SELECT proj_id, ssn, max(begindate), COUNT(ssn)
FROM ProjectEmp
GROUP BY proj_id;

/*Following will work on PostgreSQL*/
-- Both will work, but they will compute different groups.
-- Note that proj_id is not a PK by itself.

SELECT proj_id, ssn, max(begindate), COUNT(ssn)
FROM  ProjectEmp
GROUP BY proj_id, ssn;

SELECT proj_id, max(begindate), COUNT(ssn)
FROM  ProjectEmp
GROUP BY proj_id;

--
--------------------------
-- Projects with employees from at least 6 different departments.
SELECT proj_id, COUNT(distinct dno) as countDept
FROM  ProjectEmp, Emp
WHERE  ProjectEmp.ssn = Emp.ssn
GROUP BY proj_id
HAVING COUNT(distinct dno) >= 6
ORDER BY countDept;

---------
-- Employees working in more than one department. Returns empty result.
SELECT Emp.ssn, Emp.ename, count(distinct Dept.dno)
FROM  Emp, Dept
WHERE  Emp.dno = Dept.dno
GROUP BY Emp.ssn,Emp.ename
HAVING count(distinct Dept.dno) > 1
ORDER BY Emp.ssn,Emp.ename;
