SELECT a.AuthorName, bk.BookTitle
FROM Books bk
RIGHT JOIN Authors a ON bk.AuthorId = a.AuthorId;

SELECT m.MemberName, b.BorrowId, b.BookId, b.BorrowDate
FROM Borrowings b
RIGHT JOIN Members m ON b.MemberId = m.MemberId;