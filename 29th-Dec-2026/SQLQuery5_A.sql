SELECT b.BookTitle , a.AuthorName
FROm Books b
Inner Join Authors a ON b.AuthorId = a.AuthorId;

SELECT b.BookTitle , a.Authorname, a.Country
FROM Books b
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;


SELECT m.MemberName , b.Booktitle
FROm Borrowings bk
INNER JOIN Members m ON bk.MemberId = m.MemberId
INNER JOIN Books b ON bk.BookId = b.BookId;

SELECT m.MemberName, b.BookTitle, bk.BorrowDate
FROM Borrowings bk
INNER JOIN Members m ON bk.MemberId = m.MemberId
INNER JOIN Books b ON bk.BookId = b.BookId;

SELECT m.MemberName, b.BookTitle, bk.FineAmount
FROM Borrowings bk
INNER JOIN Members m ON bk.MemberId = m.MemberId
INNER JOIN Books b ON bk.BookId = b.BookId
WHERE bk.FineAmount > 0;

SELECT b.BookTitle 
FROM Borrowings bk
INNER JOIN Members m ON bk.MemberId = m.MemberId
INNER JOIN Books b ON bk.BookId = b.BookId
WHERE m.City = 'Hyderabad';


SELECT b.BookTitle, m.MemberName
FROM Borrowings bk
INNER JOIN Members m ON bk.MemberId = m.MemberId
INNER JOIN Books b ON bk.BookId = b.BookId
WHERE b.Category = 'Programming';

SELECT m.MemberName, b.BookTitle, a.AuthorName, bk.BorrowDate
FROM Borrowings bk
INNER JOIN Members m ON bk.MemberId = m.MemberId
INNER JOIN Books b ON bk.BookId = b.BookId
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;


