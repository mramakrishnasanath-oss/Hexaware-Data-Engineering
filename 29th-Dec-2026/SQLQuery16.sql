CREATE TABLE #SalesData
(
    CustomerId INT,
    ProductId INT,
    SaleDate DATETIME,
    Quantity INT,
    PaymentMode VARCHAR(30),
    OrderStatus VARCHAR(30)
);

INSERT INTO #SalesData
SELECT TOP (1000000)

    ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 100000 + 1,

    ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 1000 + 1,

    DATEADD
    (
        SECOND,
        ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 94694400,
        CAST('20240101' AS DATETIME)
    ),

    ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 10 + 1,

    CASE ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 4
        WHEN 0 THEN 'UPI'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Debit Card'
        ELSE 'Cash'
    END,

    CASE ABS(CAST(CHECKSUM(NEWID()) AS BIGINT)) % 10
        WHEN 0 THEN 'Cancelled'
        WHEN 1 THEN 'Pending'
        ELSE 'Delivered'
    END

FROM sys.all_objects A
CROSS JOIN sys.all_objects B
CROSS JOIN sys.all_objects C;