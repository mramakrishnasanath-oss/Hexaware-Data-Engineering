SELECT m.MemberId, m.MemberName, b.BorrowId, b.BookId, b.BorrowDate, b.ReturnDate
FROM Members m
LEFT JOIN Borrowings b ON m.MemberId = b.MemberId;

SELECT m.MemberId, m.MemberName, m.City
FROM Members m
LEFT JOIN Borrowings b ON m.MemberId = b.MemberId
WHERE b.BorrowId IS NULL;

SELECT bk.BookId, bk.BookTitle, b.BorrowId, b.MemberId, b.BorrowDate
FROM Books bk
LEFT JOIN Borrowings b ON bk.BookId = b.BookId;

SELECT bk.BookId, bk.BookTitle, bk.Category
FROM Books bk
LEFT JOIN Borrowings b ON bk.BookId = b.BookId
WHERE b.BorrowId IS NULL;

SELECT a.AuthorId, a.AuthorName, a.Country
FROM Authors a
LEFT JOIN Books bk ON a.AuthorId = bk.AuthorId
WHERE bk.BookId IS NULL;