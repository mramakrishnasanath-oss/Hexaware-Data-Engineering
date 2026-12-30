USE EmployeeDB;

GO

CREATE TABLE Employees (
EmployeeId INt IDENTITY(1,1) PRIMARY KEY,
EmployeeName VARCHAR(100) NOT NULL,
Department VARCHAR(50) NOT NULL,
Salary Decimal(10,2) NOT NULL CHECK (Salary > 0),
City VARCHAR(50) NULL,
JoiningDate DATE NULL,
IsActive BIT NOT NULL DEFAULT 1

);
GO