INSERT INTO Customers (CustomerName, Email, City, Phone)
VALUES
('Sameer', 'sameer@gmail.com', 'Hyderabad', '9876500001'),
('Anjali', 'anjali@gmail.com', 'Chennai', '9876500002'),
('Vikram', 'vikram@gmail.com', 'Mumbai', '9876500003'),
('Fatima', 'fatima@gmail.com', 'Hyderabad', '9876500004'),
('Rohan', 'rohan@gmail.com', 'Pune', '9876500005');




INSERT INTO Products (ProductName, Category, Price, Stock)
VALUES
('Laptop', 'Electronics', 65000, 20),
('Mouse', 'Accessories', 800, 100),
('Keyboard', 'Accessories', 1500, 50),
('Smartphone', 'Electronics', 35000, 30),
('Office Chair', 'Furniture', 8500, 15);



INSERT INTO Orders (CustomerId, ProductId, Quantity)
VALUES
(1, 1, 1),
(2, 3, 2),
(3, 4, 1),
(4, 2, 3),
(1, 5, 1);