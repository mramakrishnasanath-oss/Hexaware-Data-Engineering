CREATE TABLE Customers
(
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Phone VARCHAR(15)
);

--INSERT INTO Customers (CustomerName, Email, City, Phone)
--VALUES
--('Sameer', 'sameer@gmail.com', 'Hyderabad', '9876500001'),
--('Anjali', 'anjali@gmail.com', 'Chennai', '9876500002'),
--('Vikram', 'vikram@gmail.com', 'Mumbai', '9876500003'),
--('Fatima', 'fatima@gmail.com', 'Hyderabad', '9876500004'),
--('Rohan', 'rohan@gmail.com', 'Pune', '9876500005');