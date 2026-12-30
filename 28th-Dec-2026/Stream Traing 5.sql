------ UPDATE Operations

--1.

UPDATE Employees
SET Salary = 65000.00
WHERE EmployeeName = 'Rahul';

--2.

UPDATE Employees
SET Salary = Salary * 0.1
WHERE Department = 'IT';

--3.

UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';

--4.

UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';

--5.
UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';

--6.

UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;

--7.

UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Banglore';






SELECT * FROM Employees
