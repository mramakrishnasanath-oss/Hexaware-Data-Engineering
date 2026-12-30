---- DELETE Operations


--1.

DELETE FROM Employees
WHERE EmployeeName = 'Neha';

--2.

DELETE FROM Employees
WHERE IsActive = 0;

--3.

DELETE FROM Employees
WHERE Salary < 45000;

--4.

DELETE FROM Employees
WHERE Department = 'Finiance';


SELECT * FROM Employees