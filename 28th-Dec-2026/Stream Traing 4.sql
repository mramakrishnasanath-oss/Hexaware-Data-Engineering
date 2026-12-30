
---------- READ – SELECT Operations ---------------



SELECT * FROM Employees;


--- 2.

SELECT EmployeeName, Salary FROM Employees;

---3.

SELECT * FROM Employees
WHERE Department = 'IT';

--4.

SELECT * FROM Employees
WHERE Salary > 50000;


--5.
SELECT * FROM Employees
WHERE City = 'Hyderabad';

--6.
SELECT * FROm Employees
WHERE Salary BETWEEN 40000 AND 70000;

--7.

SELECT EmployeeName FROM Employees
WHERE Employeename LIKE 'A%';

--8.

SELECT * FROM Employees
WHERE Department IN ('IT', 'HR');

--9.

SELECT * FROM Employees
WHERE JoiningDate > '2023-01-01';


--10.

SELECT * FROM Employees
ORDER BY Salary DESC;

--11.

SELECT TOP 3  * FROM Employees
ORDER By Salary DESC;

--12.


SELECT DISTINCT Department
FROM Employees;

--13.

SELECT * FROM Employees
WHERE Department = 'IT' AND Salary > 60000;


--14.

SELECT * FROm Employees
WHERE Department <> 'Sales';

--15.

SELECT EmployeeName FROM Employees
WHERE EmployeeName LIKE '%A';

