;WITH Numbers AS
(
    SELECT TOP (1000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Num
    FROM sys.all_objects A
    CROSS JOIN sys.all_objects B
)
INSERT INTO Products
(
    ProductName,
    Category,
    Price
)
SELECT
    CONCAT('Product ', Num),

    CASE Num % 5
        WHEN 0 THEN 'Electronics'
        WHEN 1 THEN 'Furniture'
        WHEN 2 THEN 'Clothing'
        WHEN 3 THEN 'Accessories'
        ELSE 'Appliances'
    END,

    100 + (Num * 25)

FROM Numbers;