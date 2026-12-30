SELECT
    OBJECT_NAME(object_id) AS TableName,
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id IN
(
    OBJECT_ID('Customers'),
    OBJECT_ID('Products'),
    OBJECT_ID('Sales')
);