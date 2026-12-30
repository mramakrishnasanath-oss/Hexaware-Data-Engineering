;WITH Numbers AS
(
    SELECT TOP (100000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Num
    FROM sys.all_objects A
    CROSS JOIN sys.all_objects B
)
INSERT INTO Customers
(
    CustomerName,
    Email,
    City,
    CustomerType
)
SELECT
    CONCAT('Customer ', Num),
    CONCAT('customer', Num, '@example.com'),

    CASE Num % 6
        WHEN 0 THEN 'Hyderabad'
        WHEN 1 THEN 'Bangalore'
        WHEN 2 THEN 'Chennai'
        WHEN 3 THEN 'Mumbai'
        WHEN 4 THEN 'Delhi'
        ELSE 'Pune'
    END,

    CASE
        WHEN Num % 10 = 0 THEN 'Premium'
        ELSE 'Regular'
    END

FROM Numbers;