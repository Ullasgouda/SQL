-- QUESTIONS on SUBQUERY
use batch10;
select*from dept;


-- 1.DISPLAY ALL THE EMPLOYEES WHOSE DEPARTMET NAMES ENDING 'S'


select first_name
from emp1
where deptno in (select deptno
from dept
where dname like '%n');


-- 2.QUERY TO DISPLAY THE EMPLOYEE NAMES WHO IS HAVING MAXIMUM SALARY IN DEPT NAME "ACCOUNTING"

select first_name ,sal
from emp1
where deptno in (select deptno
from emp1
where job in ('ACCOUNTING'))and sal in (select max(sal)
from emp1
where deptno in (select deptno
from emp1
where job in ('ACCOUNTING')));

-- 3.QUERY TO DISPLAY THE DEPT NAME WHO IS HAVING HIGHEST COMMISSION

select dname
from dept
where deptno in (select deptno
from emp1
group by deptno
having max(comm));



-- 4. QUERY TO DISPLAY THE EMPLOYEE NAMES WHOSE DEPARTMENT NAME HAS 2ND CHARACTER AS 'O'.



select first_name
from emp1
where deptno in (select deptno
from dept
where dname like'_o%');




-- 5. QUERY TO DISPLAY ALL THE EMPLOYEES WHO’S DEPT NUMBER IS SAME AS SCOTT.


select *
from emp1
where deptno in ( select deptno
from dept
where dname in ('SCOTT'));



-- 6.QUERY TO DISPLAY ALL THE EMPLOYEES IN 'OPERATIONS AND ACCOUNTING' DEPT.




select *
from emp1
where deptno in (select deptno
from dept
where dname in ('OPERATIONS','ACCOUNTING'));


-- 7.LIST THE EMPLOYEES WHO HAS SALARY GREATER THAN MILLER
select *
from emp1
where sal > (select sal
from emp1
where first_name in ('Ullasgouda'));


-- 8. LIST DEPARTMENT NAME HAVING ATLEAST 3 SALESMAN
select dname
from dept
where deptno in ( select deptno
from emp1
where job in ('Python Developer','Java Developer')
group by deptno
having count(*)>3);


-- 9. DISPLAY THE DNAME OF AN EMPLOYEES WHO HAS  NO REPORTING MANAGER.
select dname 
from dept
where deptno in (select deptno
from emp1
where job not in ('Python Developer','Java Developer')
);



-- 10. LIST ALL THE EMPLOYEES WHO ARE REPORTING TO JONES MANAGER
select first_name
from emp1
where deptno in (select deptno
from emp1
where first_name in ('Ullasgouda'));



-- 11. LIST EMPLOYEES FROM RESEARCH&ACCOUNTING HAVING ATLEAST 2 REPORTING.
select first_name
from emp1
where deptno in (select deptno
from emp1
where job in ('Python Developer','Java Developer')
group by deptno
having count(*) >2);




-- 12. DISPLAY THE DEPARTNAME OF THE EMPLOYEE WHOSE NAME DOES NOT STARTS WITH S AND SALARY BETWEEN 1500 TO 3000.

select dname 
from dept
where deptno in (select deptno
from emp1
where first_name like 'S%' and sal between 15000 and 30000);

-- 13.DISPLAY LOCATION OF EMPLOYEE WHOSE SALARY IS MINIMUM SALARY BUT SALARY IS GREATER THAN 2000
select * from emp1;
select *from dept;
select loc
from dept 
where deptno in (select deptno
from emp1
group by deptno
having min(sal)>2000);

-- 14. DISPLAY THE LOCATION OF AN EMPLOYEE IN ACCOUNTING DEPARTMENT.

select loc
from dept
where deptno in (select deptno
from emp1
where job in ('Python Developer'));

-- 15. DISPLAY THE DEPARTMENT ‘S LOCATION THAT IS HAVING GREATER THAN FOUR EMPLOYEES IN IT.

select loc
from dept
where deptno in (select deptno
from emp1
group by deptno
having count(*)>4);


-- 16. WRITE A QUERY TO DISPLAY ALL THE EMPLOYEE WHOSE JOB NOT SAME AS ALLEN AND SALARY IS GREATER THAN MARTIN.

select first_name
from emp1
where sal>(select sal
from emp1
where first_name in ('Ullasgouda'));

-- 17. DISPLAY ALL THE EMPLOYEES WHO IS HAVING LOCATION IS SAME AS ADAM'S MANAGER?
SELECT 
    first_name
FROM
    emp1
WHERE
    deptno IN (SELECT 
            deptno
        FROM
            dept
        WHERE
            loc IN (SELECT 
                    loc
                FROM
                    dept
                WHERE
                    deptno IN (SELECT 
                            deptno
                        FROM
                            emp1
                        WHERE
                            first_name = 'Ullasgouda')));
use batch10;

-- 18. DISPLAY THE JOB, MANAGER NUMBER OF EMPLOYEES WHO IS WORKING FOR JONES?
select job,comm
from emp1
where deptno in (select deptno
from emp1
where first_name in ('Ullasgouda'));

-- 19. DISPLAY THE EMPLOYEE NAMES, HIGHER DATE, COMMISSION OF FORD'S MANAGER?
select first_name,hiredate,comm
from emp1
where empno in (select mgr
from emp1
where first_name in ('Ullasgouda'));
use batch10;
-- 20. DISPLAY THE NUMBER OF EMPLOYEES WHO ARE GETTING SALARY LESS THAN THE BLAKE'S MANAGER

select count(*)
from emp1
where sal< all(select sal
from emp1
where mgr in(select empno
from emp1
where first_name in ('Ullasgouda')));
select * from dept;
-- 21. LIST EMPLOYEES WHO LOCATED IN CHICAGO AND THEIR COMMISSION IS ZERO.
select first_name
from emp1
where deptno in (select deptno
from dept
where loc in ('Bangalore') )and comm is null ;

-- 22. LIST EMPLOYEES WHO WORK FOR SALES DEPARTMENT AND THEIR SALARY GREATER THAN AVERAGE SALARY OF THEIR DEPARTMENT.

select *
from emp1
where sal> all(select avg(sal)
from emp1
where deptno in(select deptno 
from dept
where dname in ('Python')));
-- 23. LIST EMPLOYEES WHO ARE WORKING IN RESEARCH DEPARTMENT AND THEY ARE MANAGER.
select * from emp1;
select * from dept;
select *
from emp1
where deptno in (select deptno
from dept
where dname in ('python'))and empno in (select mgr 
from emp1
where mgr is not null );

-- 24. DISPLAY DEPARTMENT NAME OF THE EMPLOYEES WHO EARN COMMISSION.

select dname 
from dept
where deptno in (select deptno 
from emp1
where comm is not null );


-- 25. DISPLAY DEPARTMENT NAME OF THE EMPLOYEE WHO EARN MAXIMUM SALARY AND HAVE NO REPORTING MANAGER.
select dname
from dept
where deptno in (select deptno 
from emp1
where sal in (select max(sal)
from emp1
where mgr is null )and mgr is null);


-- 26. DISPLAY EMPLOYEE DETAILS WHO ARE REPORTING TO BLAKE AND HAVE COMMISSION WITHOUT USING NULL OR NOT NULL
select first_name
from emp1
where mgr in ( select empno
from emp1
where first_name in ('Ullasgouda')and comm > 0);
-- 27. LIST ALL THE DEPTNAME AND LOC OF ALL THE SALESMAN MANAGER-MANAGER'S
select dname , loc
from dept
where deptno in (select deptno 
from emp1
where empno in (select mgr 
from emp1
where first_name in ('Ullasgouda')));

-- 28. LIST THE EMPLOYEE DEPTNAME AND LOC OF ALL THE EMPLOYEES WHO ARE CLERK ,REPORTING TO BLAKE AND SALARY IS LESSER THAN MARTIN SALARY
select dname ,loc 
from dept
where deptno in (select deptno 
from emp1 
where job in ('Python developer')and empno in (select mgr 
from emp1
where first_name in ('Ullasgouda'))and sal<(select sal
from emp1
where first_name in ('Ullasgouda')));
select * from emp1;
select * from dept;
-- 29. LIST THE EMPLOYEES WHO DOES NOT DIRECTLY REPORT TO PRESIDENT,HAVE COMMISSION AND SALARY MORE THAN MAX SALARY OF 
-- ALL THE CLERK WITHOUT USING NULL OR NOT NULL

SELECT *
FROM emp1
WHERE mgr > 0
AND comm > 0
AND sal > (
    SELECT MAX(sal)
    FROM emp1
    WHERE job = 'Python Developer'
);


-- 30. LIST THE EMPLOYEES WHO JOINED AFTER 2 YEARS OF FIRST EMPLOYEE OF THE COMPANY AND MORE THAN BLAKE SALARY
select *
from emp1
where hiredate > all(select date_add(min(hiredate),interval 2 year)
from emp1
)and sal>(select sal
from emp1
where first_name in ('ullasgouda'));



-- 31. DISPLAY LOCATION OF ALL THE EMPLOYEES WHO REPORTING TO BLAKE
select loc 
from dept 
where deptno in (select deptno 
from emp1
where mgr in (select empno
from emp1
where first_name in ('Ullasgouda')));
 
-- 32. LIST ALL THE EMPLOYEES WHOSE JOB IS SAME AS JONES AND THEIR SALARY LESSER THAN SCOTT
select * 
from emp1
where job in (select job 
from emp1
where first_name in ('Ullasgouda'))and sal< (select sal
from emp1
where first_name in ('Chidanand'));


-- 33.DISPLAY ALL THE EMPLOYEES OF DEPARTMENT 30, 20 WITH THERE ANUAL SALARY AND HAVING ATLEAST 3 EMPLOYEES
select *,sal*12
from emp1
where deptno in (select deptno 
from emp1
group by deptno
having count(*)>3 and deptno in(20,30));
use batch10;
-- 34.DISPLAY ALL THE EMPLOYEES WHO ARE EARN LESS THAN ANY OF THE SALESMAN?
select first_name
from emp1
where sal <(select sal
from emp1
where first_name in ('Ullasgouda')); 


-- 35.DISPLAY ALL THE EMPLOYEES WHO ARE JOINED BEFORE THE LAST PERSON?
select *
from emp1 
where hiredate < (select max(hiredate)
from emp1
);
use batch10;

-- 35.FIND 3RD MINIMUM SALARY IN THE EMPLOYEE TABLE.
select sal
from emp1
where sal>all (select min(sal)
from emp1
where sal> all (select min(sal)
from emp1));
select * from emp1;



-- 36.DISPLAY ALL THE EMPLOYEES WHO ARE EARNING MORE THAN ANY OF THE MANAGER.
select *
from emp1
where sal > all (select sal
from emp1
where empno in  (select mgr 
from emp1
where sal in (select max(sal)
from emp1
where mgr is not null )));
select *
from emp1
where empno in (select mgr 
from emp1
where sal in (select max(sal)
from emp1));

select * from emp1 where mgr is not null;
-- 37.LIST EMPLOYEES WHO JOINED AFTER 4 YEARS OF 1ST EMPLOYEE OF THE COMPANY AND LESS THAN BLAKE SALARY.
select *
from emp1 
where hiredate> (select date_add(min(hiredate),interval 4 year)
from emp1
)and sal>(select sal
from emp1
where first_name in ('Ullasgouda'));


-- 38. DISPLAY THE DEPARTMENT INFORMATION OF EMPLOYEE WHO IS WORKING FOR NEW YORK LOCATION
select *
from dept
where loc in ('Pune');

-- 39  DISPLAY LOCATION OF EMPLOYEES, WHOSE NAME DOESN'T START WITH A AND SALARY BETWEEN 1000 AND 3000.
select loc
from dept 
where deptno in (select deptno 
from emp1
where first_name  not like 'A%' and sal between 10000 and 20000);



-- 40. DISPLAY DEPARTMENT NAME OF ALL THE EMPLOYEES WHO ARE REPORTING TO BLAKE.
select dname
from dept
where deptno in(select deptno 
from emp1
where mgr in (select empno
from emp1
where first_name in ('Ullasgouda')));


-- 41. DISPLAY MARTIN'S MANAGER'S MANAGER'S DEPARTMENT NAME AND  LOCATION.
select dname ,loc
from dept
where deptno in( select deptno
from emp1
where empno in  (select mgr
from emp1
where empno in (select mgr
from emp1
where first_name in ('Ullasgouda'))));
-- 42.DISPLAY THE MANAGER NUMBER,JOB AND DEPARTMENT NUMBER FOR THOSE WHO DON'T HAVE COMMISSION IN THE LOCATION CHICAGO OR DALLAS
select  *
from emp1
where empno in ( select mgr
from emp1
where comm is not null and deptno in(select deptno 
from dept
where loc in('Bangalore','Hyderabad')));
select * from dept ;
select * from emp1 where deptno in (10,30);
-- 43.DISPLAY THE EMPLOYEE DETAILS WITH THEIR ANNUAL SALARY WHO EARN MAXIMUM COMMISSION
select * ,sal*12 Annual_Salary
from emp1
where comm in(select max(comm)
from emp1);


-- 44.DISPLAY ALL THE EMPLOYEE WHOSE DEPARTMENT IS SALES AND WHO IS EARNING SOME COMMISSION (I.E COMMISSION IS NOT NULL OR ZERO)
-- AND WHO IS HIRED BEFORE THE LAST PERSON HIRED.
select *
from emp1
where deptno in ( select deptno
from dept
where dname in ('Pyhton'))and comm in(select comm
from emp1
where comm > 0 and comm is not null )and hiredate > (select max(hiredate)
from emp1);


-- 45.DISPLAY ALL THE DEPARTMENT NAMES FOR WARD'S MANAGER'S MANAGER 
select *
from dept 
where deptno in ( select deptno 
from emp1
where empno in(select mgr
from emp1
where empno in (select mgr
from emp1
where first_name in ('Ullasgouda'))));


-- 46:DISPLAY DEPARTMENT NAMES OF EMPLOYEE'S WHOSE SALARY IS GREATER THAN AVERAGE SALARY OF ALL THE CLERK'S
select * 
from dept
where deptno in(select deptno
from emp1
where sal > (select avg(sal)
from emp1
where job in ('Python developer')));
-- 47.DISPLAY THE LAST EMPLOYEE RECORD WITH 25% HIKE IN SALARY.
select sal*0.25 'sal after 25% hike'
from emp1
where hiredate in ( select max(hiredate)
from emp1);
-- 48.DISPLAY THE DEPARTMENT NUMBER WHO WORKING IN SALES DEPARTMENT AND THEY ARE MANAGER.
SELECT 
    *
FROM
    dept
WHERE
    deptno IN (SELECT 
            deptno
        FROM
            emp1
        WHERE
            job IN ('Python developer')
                AND empno IN (SELECT 
                    mgr
                FROM
                    emp1));

-- 49.DISPLAY DEPARTMENT NAME OF THE EMPLOYEE WHO EARN MINMUM SALARY AND HAVE REPORTING MANAGER.
select *
from dept
where deptno in ( select deptno 
from emp1
where sal in (select min(sal)
from emp1)and mgr is not null );

-- 50.DISPLAY HIREDATE AND JOB OF ALL THE EMPLOYEES WORKING FOR SALES
select hiredate , job 
from emp1
where job in ('sales');
-- 51.DISPLAY LOCATION AND DNAME OF EMPLOYEE WHO WORKING AS PRESIDENT
SELECT loc, dname
FROM dept
WHERE deptno IN (
    SELECT deptno
    FROM emp1
    WHERE empno IN (select mgr
    from emp1
    where empno in (
        SELECT mgr
        FROM emp1
        WHERE mgr IN (
            SELECT empno
            FROM emp1
        )
    )
));
-- 52.DISPLAY THE DNAME OF EMPLOYEES WHOES SALARY IS MAXIMUM SALARY BUT LESSER THAN 3000
select dname
from dept
where deptno  in ( select deptno 
from emp1
where sal in ( select max(sal)
from emp1
where sal<30000)); 
-- 53.DISPLAY THE DEPARTMENT NAME WHO ARE REPORTING TO ADAMS.
select dname
from dept
where deptno in ( select deptno 
from emp1
where empno in ( select mgr
from emp1
where empno in ( select mgr
from emp1
where mgr is not null)));
-- 54.DISPLAY LAST EMPLOYEE RECORD ACCORDING TO EMPNO.
select *
from emp1
where empno in (select max(empno)
from emp1);
-- 55.DISPLAY ALL THE EMPLOYEE WHOSE SALARY IS GREATER THAN AVERAGE SALARY OF DEPARTMENT 30.
select *
from emp1
where sal < (select avg(sal)
from emp1
where deptno in (30));

-- 56.DISPLAY THE NUMBER OF EMPLOYEES WHO WORK FOR RESEARCH DEPT AND THEIR SALARY IS LESSER THAN ONE OF THE SALARY IN DEPARTMENT IN 10.
select count(*)
from dept
where deptno in (select deptno 
from dept
where dname in ('Python') and deptno in (select deptno 
from emp1
where sal < any (select sal
from emp1
where deptno in (10))));
use batch10;
-- 57.DISPLAY THE DNAME THAT ARE HAVING CLERK IN IT.
select dname 
from dept
where deptno in (select deptno 
from emp1
where deptno in(select deptno 
from emp1
where job in ('Python developer')));
-- 58.DISPLAY THE DEPARTMENT NAMES THAT ARE HAVING ATLEAST ONE L IN IT.
select * 
from dept
where deptno in ( select deptno 
from dept
where dname like '%l%');

-- 59. DISPLAY ALL THE EMPLOYEES WHO ARE JOINED AFTER BLAKE.
select *
from emp1
where hiredate < (select hiredate 
from emp1
where first_name in ('Ullasgouda'));


-- 60. LIST THE DEPT NAME THAT ARE HAVING AT LEAST 3 EMPLOYEES BUT NOT MORE THAN 5 EMPLOYEES IN IT.
select *
from dept
where deptno in (select deptno 
from emp1
group by deptno 
having count(*) between 3 and 4);


-- 61. DISPLAY THE LOCATION OF ALL EMPLOYEES WHOSE REPORTING MANAGER SALARY IS GREATER THAN 2000.
select * 
from dept
where deptno in (select deptno 
from emp1
where mgr in (select empno 
from emp1
where sal >30000));



-- 62.SELECT THE EMPLOYEES WHOSE DNAME IS HAVING AT LEAST TWO 'E' IN IT.
select *
from emp1
where deptno in (select deptno 
from dept
where dname like '%e%');



-- 63.DISPLAY ENAME,SAL OF EMPLOYEES WHO ARE EARNING MORE THAN ANY OF THE ANALYST.
select first_name,sal
from emp1
where sal > any (select sal
from emp1
where  job like '%Analyst');
-- 64.SELECT ALL THE EMPLOYEES WHO ARE WORKING FOR CHICAGO
select *
from emp1
where deptno in (select deptno 
from dept
where loc in ('Pune'));


-- 65. QUERY TO DISPLAY EMPLOYEE NAMES WHO IS HAVING MINIMUM SALARY IN DEPARTMENT RESEARCH.
select first_name
from emp1
where sal in (select max(sal)
from emp1
where deptno in (select deptno 
from dept
where dname in ('Python')));


-- 66.LIST THE DEPARTMENT NAMES THAT ARE HAVING SALESMAN.
select *
from dept
where deptno in (select deptno 
from emp1
where job in('Python developer'));


-- 67. LIST THE DEPARTMENT NAMES THAT ARE HAVING AT LEAST 3 EMPLOYES IN IT.

select dname 
from dept
where deptno in (select deptno 
from emp1
group by deptno
having count(*)>3);



-- 68.LIST EMPLOYEES FROM RESEARCH AND ACCOUNTING DEPARTMENT HAVING ATLEAST TWO REPORTING
select *
from emp1
where deptno in (select deptno 
from dept
where dname in ('Python','Java')) and empno in ( select mgr 
from emp1
where mgr is not null
GROUP BY mgr
HAVING COUNT(*) >= 2);


-- 69.WRITE A QUERY TO DISPLAY EMPLOYEE NAME, JOB,LOCATION OF ALL EMPLOYEES WHO ARE WORKING AS MANAGER AND WORKS AT CHICAGO.
select emp1.first_name,emp1.job,dept.loc 
from emp1
inner  join dept
on emp1.deptno = dept.deptno
where emp1.empno in (select mgr
from emp1
where emp1.mgr is not null) and dept.loc in ('Pune'); 


-- 70. SELECT ENAME OF EMPLOYEE WHO EARNS 2ND MAX SALARY AND WORKS FOR LOCATION DALLAS.
select *
from emp1
where sal=(select max(sal)
from emp1
where sal<(select max(sal)
from emp1) and deptno in ( select deptno
from dept
where loc in ('Pune')));

select * from dept;
-- 71. WRITE A QUERY TO DISPLAY THE EMPLOYEE INFORMATION WHO IS NOT TAKING COMMISSION AND JOINED COMPANY AFTER JULY 83.
SELECT *
FROM emp1
WHERE comm IS NULL
  AND hiredate > (
      SELECT MAX(hiredate)
      FROM emp1
      WHERE hiredate <= '1983-07-31'
  );
select * from emp1;

-- 72.LIST EMPLOYEES FROM SALES AND RESEARCH DEPARTMENT HAVING ATLEAST 2 REPORTING EMPLOYEES .
select *
from emp1
where empno in ( select mgr
from emp1
group by mgr 
having count(*)>2 )and deptno in ( select deptno
from dept
where dname in ('Python','Java'));


-- 73.LIST EMPLOYEES WHO HAVE COMMISSION GREATER THAN MAXIMUM SALARY OF ALL THE SALESMAN AND WHO DO NOT REPORT TO KING DIRECTLY .
select *
from emp1
where comm > (select max(sal)
from emp1
where job in ('Python Developer')and mgr is null);
select * from emp1;
-- 74.DISPLAY THE LOCATION OF ALL THE DEAPRTMENTS WHICH HAVE EMPLOYEES JOINED IN THE YEAR 81
select loc
from dept
where deptno in (select deptno 
from emp1
where hiredate like ('2020-_____'));

-- 75.DISPLAY DEPARTMENT WISE MINIMUM SALARY WHICH IS LESS THAN AVERAGE SALARY OF EMPLOYEES.
select deptno
from emp1
group by deptno
having max(sal)<(Select avg(sal)
from emp1);

-- 76.DISPLAY ALL THE EMPLOYEES WHO ARE REPORTING TO 'JONES'.
select *
from emp1
where mgr in (select empno 
from emp1
where first_name in ( 'Ullasgouda'));
-- 77.DISPLAY ALL THE EMPLOYEE INFORMATION WHO ARE LIVING IN A LOCATION WHICH IS HAVING AT LEAST 2 'O' IN IT.
select *
from emp1
where deptno in (select deptno 
from dept 
where loc like '%a%a%') ;
-- 78. Employees from department 10 earning more than ALL employees in other departments
SELECT first_name FROM emp1
WHERE deptno = 10
AND sal > ALL (SELECT sal FROM emp1 WHERE deptno <> 10);


-- 79. Employees earning the highest salary in their respective jobs
SELECT first_name, job, sal FROM emp1 e
WHERE sal = (SELECT MAX(sal) FROM emp1 WHERE job = e.job);


-- 80. Employee number and name of highest-paid CLERK
SELECT empno, first_name FROM emp1
WHERE job = 'CLERK'
AND sal = (SELECT MAX(sal) FROM emp1 WHERE job = 'CLERK');


-- 81. SMITH's manager's manager hire date
SELECT hiredate FROM emp1
WHERE empno = (SELECT mgr FROM emp1
WHERE empno = (SELECT mgr FROM emp1 WHERE first_name = 'SMITH'));


-- 82. Count SALESMAN employees in NEW YORK and CHICAGO
SELECT COUNT(*) FROM emp1
WHERE job = 'SALESMAN'
AND deptno IN (SELECT deptno FROM dept
WHERE loc IN ('NEW YORK', 'CHICAGO'));


-- 83. Department names of employees hired between 1981 and 1982 with salary > 1800
SELECT DISTINCT d.dname FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.hiredate BETWEEN '1981-01-01' AND '1982-12-31'
AND e.sal > 1800;


-- 84. Location of highest-paid employee without a reporting manager
SELECT d.loc FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.mgr IS NULL
AND e.sal = (SELECT MAX(sal) FROM emp1 WHERE mgr IS NULL);


-- 85. ACCOUNTING employees earning more than their department average
SELECT e.* FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE d.dname = 'ACCOUNTING'
AND e.sal > (SELECT AVG(e2.sal) FROM emp1 e2
WHERE e2.deptno = e.deptno);


-- 86. Location of employees earning commission
SELECT DISTINCT d.loc FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.comm IS NOT NULL;


-- 87. Employees not directly reporting to PRESIDENT, having commission
-- and salary greater than maximum CLERK salary
SELECT * FROM emp1
WHERE mgr NOT IN (SELECT empno FROM emp1 WHERE job = 'PRESIDENT')
AND comm > 0
AND sal > (SELECT MAX(sal) FROM emp1 WHERE job = 'CLERK');


-- 88. Employees earning more than average salary of department 20
SELECT * FROM emp1
WHERE sal > (SELECT AVG(sal) FROM emp1 WHERE deptno = 20);


-- 89. CLERKS reporting to BLAKE earning less than MARTIN
SELECT e.first_name, d.dname, d.loc FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.job = 'CLERK'
AND e.mgr = (SELECT empno FROM emp1 WHERE first_name = 'BLAKE')
AND e.sal < (SELECT sal FROM emp1 WHERE first_name = 'MARTIN');


-- 90. Location and department name of managers earning less than ALL CLERKS
SELECT DISTINCT d.loc, d.dname FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.empno IN (SELECT mgr FROM emp1 WHERE mgr IS NOT NULL)
AND e.sal < ALL (SELECT sal FROM emp1 WHERE job = 'CLERK');


-- 91. Locations of employees who have commission
SELECT DISTINCT d.loc FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.comm IS NOT NULL;


-- 92. EMPNO, ENAME and JOB containing letter E, ordered by EMPNO descending
SELECT empno, first_name, job FROM emp1
WHERE job LIKE '%E%'
ORDER BY empno DESC;


-- 93. Department details where employees have the same reporting manager
SELECT DISTINCT d.dname, d.loc, d.deptno FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.mgr IN (SELECT mgr FROM emp1
WHERE mgr IS NOT NULL
GROUP BY mgr HAVING COUNT(*) > 1);


-- 94. Average salary of employees in ACCOUNTING
SELECT AVG(e.sal) FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE d.dname = 'ACCOUNTING';


-- 95. All employees hired in 1981
SELECT * FROM emp1
WHERE hiredate >= '1981-01-01'
AND hiredate < '1982-01-01';


-- 96. SMITH and PRESIDENT employees with 35% salary hike
SELECT *, sal * 1.35 AS increased_salary FROM emp1
WHERE first_name = 'SMITH' OR job = 'PRESIDENT';


-- 97. Count employees whose commission is greater than salary
SELECT COUNT(*) FROM emp1 WHERE comm > sal;


-- 98. Employees whose daily salary is greater than 1500 and joined before 1982
SELECT * FROM emp1
WHERE sal / 30 > 1500
AND hiredate < '1982-01-01';


-- 99. Count employees whose commission is greater than salary
SELECT COUNT(*) FROM emp1 WHERE comm > sal;


-- 100. Employees whose daily salary is greater than 1500 and joined before 1982
SELECT * FROM emp1
WHERE sal / 30 > 1500
AND hiredate < '1982-01-01';


-- 101. Employees with SMITH's job, JONES's department and salary > TURNER
SELECT * FROM emp1
WHERE job = (SELECT job FROM emp1 WHERE first_name = 'SMITH')
AND deptno = (SELECT deptno FROM emp1 WHERE first_name = 'JONES')
AND sal > (SELECT sal FROM emp1 WHERE first_name = 'TURNER');


-- 102. Employees whose name starts with S, salary > ALLEN and < FORD
SELECT * FROM emp1
WHERE first_name LIKE 'S%'
AND sal > (SELECT sal FROM emp1 WHERE first_name = 'ALLEN')
AND sal < (SELECT sal FROM emp1 WHERE first_name = 'FORD');


-- 103. CLERKS and ANALYSTS not working in DALLAS
SELECT * FROM emp1
WHERE job IN ('CLERK', 'ANALYST')
AND deptno IN (SELECT deptno FROM dept WHERE loc <> 'DALLAS');


-- 104. Department names having at least one manager
SELECT dname FROM dept
WHERE deptno IN (
    SELECT deptno FROM emp1
    WHERE empno IN (SELECT mgr FROM emp1 WHERE mgr IS NOT NULL)
);


-- 105. Maximum salary of SALES department
SELECT MAX(e.sal) FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE d.dname = 'SALES';


-- 106. Second maximum salary
SELECT MAX(sal) FROM emp1
WHERE sal < (SELECT MAX(sal) FROM emp1);


-- 107. Department name of employee earning third maximum salary
SELECT d.dname FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.sal = (
    SELECT MAX(sal) FROM emp1
    WHERE sal < (
        SELECT MAX(sal) FROM emp1
        WHERE sal < (SELECT MAX(sal) FROM emp1)
    )
);


-- 108. Employees earning more than ALL managers
SELECT * FROM emp1
WHERE sal > ALL (
    SELECT DISTINCT e1.sal FROM emp1 e1
    WHERE e1.empno IN (SELECT mgr FROM emp1 WHERE mgr IS NOT NULL)
);


-- 109. Employees earning more than ANY manager
SELECT * FROM emp1
WHERE sal > ANY (
    SELECT DISTINCT e1.sal FROM emp1 e1
    WHERE e1.empno IN (SELECT mgr FROM emp1 WHERE mgr IS NOT NULL)
);


-- 110. ANALYSTS earning more than ANY manager
SELECT empno, job, sal FROM emp1
WHERE job = 'ANALYST'
AND sal > ANY (
    SELECT DISTINCT e1.sal FROM emp1 e1
    WHERE e1.empno IN (SELECT mgr FROM emp1 WHERE mgr IS NOT NULL)
);


-- 111. Department name and location of employees reporting to CLARK
SELECT DISTINCT d.dname, d.loc FROM emp1 e
JOIN dept d ON e.deptno = d.deptno
WHERE e.mgr = (SELECT empno FROM emp1 WHERE first_name = 'CLARK');


-- 112. All employees working in DALLAS
SELECT * FROM emp1
WHERE deptno IN (SELECT deptno FROM dept WHERE loc = 'DALLAS');


-- 113. Employees earning more than average salary of department 20
SELECT * FROM emp1
WHERE sal > (SELECT AVG(sal) FROM emp1 WHERE deptno = 20);


-- 114. All employees earning maximum salary
SELECT * FROM emp1
WHERE sal = (SELECT MAX(sal) FROM emp1);


-- 115. First employee record based on hire date
SELECT * 
FROM emp1
where hiredate = (select min(hiredate)
from emp1);
select * from emp1;
select * from dept;