DELETE FROM Orders
WHERE OrderId = 5;

DELETE FROM CustomersWHERE IsActive  =0
AND NOT EXITS (
SELECt 1 FROm Orders
WHERE Orders.CustomerId = Customers.CustomerId
);

DELETE FROm Products
WHERE ProductId = 5;