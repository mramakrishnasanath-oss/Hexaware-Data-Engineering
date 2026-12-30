-- Additional Challenges

--1.

SELECT COUNT(*) FROM Employees;


--2.
SELECT MAX(salary), MIN(Salary) FROM Employees;


--3.

SELECT AVG(Salary) FROM Employees;

--4.

SELECT SUM(Salary) FROM Employees;

--5.

SELECt DEpartment, COUNT(*) FROm Employees
GROUP BY Department;

--6.

SELECT Department , AVG(Salary) FROM Employees
GROUP BY Department;

--7.

SELECT Department,COUNT(*) FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;

--8.
SELECT MAX(Salary) AS SecondHighestSalary FROM Employees
WHERE Salary < (SELECT MAX(Salary) FROM Employees);



