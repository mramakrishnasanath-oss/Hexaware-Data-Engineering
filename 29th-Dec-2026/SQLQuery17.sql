INSERT INTO Sales
(
    CustomerId,
    ProductId,
    SaleDate,
    Quantity,
    UnitPrice,
    TotalAmount,
    PaymentMode,
    OrderStatus
)
SELECT
    S.CustomerId,
    S.ProductId,
    S.SaleDate,
    S.Quantity,
    P.Price,
    S.Quantity * P.Price,
    S.PaymentMode,
    S.OrderStatus
FROM #SalesData S
INNER JOIN Products P
    ON S.ProductId = P.ProductId;

DROP TABLE #SalesData;