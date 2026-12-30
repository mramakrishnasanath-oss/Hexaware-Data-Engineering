SELECT COUNT(*) AS TotalBookTitles FROM Books;

SELECT SUM(AvailableCopies) AS TotalAvailableCopies FROM Books;

SELECT MAX(Price) AS HighestPrice FROM Books;

SELECT MIN(Price) AS LowestPrice FROM Books;

SELECT AVG(Price) AS AveragePrice FROM Books;


SELECT SUM(FineAmount) AS TotalFines FROM Borrowings;

SELECT City, COUNT(*) AS MemberCount
FROM Members
GROUP BY City;

SELECT Category, COUNT(*) AS BookCount
FROM Books
GROUP BY Category;

SELECT Category, AVG(Price) AS AvgPrice
FROM Books
GROUP BY Category;

SELECT a.AuthorName, COUNT(bk.BookId) AS BookCount
FROM Authors a
LEFT JOIN Books bk ON a.AuthorId = bk.AuthorId
GROUP BY a.AuthorId, a.AuthorName;

SELECT m.MemberName, COUNT(b.BorrowId) AS BorrowCount
FROM Members m
LEFT JOIN Borrowings b ON m.MemberId = b.MemberId
GROUP BY m.MemberId, m.MemberName;


SELECT m.MemberName, COUNT(b.BorrowId) AS BorrowCount
FROM Members m
INNER JOIN Borrowings b ON m.MemberId = b.MemberId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(b.BorrowId) > 1;


SELECT Category, COUNT(*) AS BookCount
FROM Books
GROUP BY Category
HAVING COUNT(*) > 2;

SELECT m.MemberName, SUM(ISNULL(b.FineAmount, 0)) AS TotalFine
FROM Members m
LEFT JOIN Borrowings b ON m.MemberId = b.MemberId
GROUP BY m.MemberId, m.MemberName;

WITH BookBorrowCounts AS (
    SELECT bk.BookId, bk.BookTitle, COUNT(b.BorrowId) AS BorrowCount
    FROM Books bk
    INNER JOIN Borrowings b ON bk.BookId = b.BookId
    GROUP BY bk.BookId, bk.BookTitle
)
SELECT BookTitle, BorrowCount
FROM BookBorrowCounts
WHERE BorrowCount = (SELECT MAX(BorrowCount) FROM BookBorrowCounts);

SELECT SUM(Price * AvailableCopies) AS TotalInventoryValue FROM Books;