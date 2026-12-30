select ProductName, Price FROM Products;

SELECT * FROM Customers
WHERE City = 'Hyderabad';

SELECT * FROM Products
WHERE Price > 10000;

SELECT * FROM Products
WHERE Category = 'Electronics' AND Price > 40000;


SELECT * FROM Customers
WHERE City = 'Hyderabad' OR City = 'Mumbai';

SELECT * FROM Products
WHERE Price BETWEEN 1000 AND 10000;



SELECT * FROM Customers
WHERE CustomerName LIKE 'S%';

SELECT * FROm Products
ORDER BY Price DESC;

SELECT TOP 3 * FROm PRoducts
ORDER BY PRice DESC;

SELECT DISTINCT Category FROM Products;


UPDATE Products
SET Price = 70000
WHERE ProductId = 1;


UPDATE Customers
SET CustomerName = 'Rama Krishna Sanath', City = 'Bangalore'
WHERE CustmorId = 1;

UPDATE Products
SET Price = Price * 1.10
WHERE Category = 'Electronics';

UPDATE Products
SET Stock = Stock - 5
WHERE ProductId = 2;

UPDATE Orders
SET OrderStatus  = 'Delivered'
WHERE OrderId = 1;

UPDATE Customers
SET IsActive = 0
WHERE CustomerId = 5;`