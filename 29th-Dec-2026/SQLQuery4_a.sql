SELECT COUNT(*) AS TotalAuthors FROM Authors;             
SELECT COUNT(*) AS TotalBooks FROM Books;                  
SELECT COUNT(*) AS TotalMembers FROM Members;              
SELECT COUNT(*) AS TotalBorrowings FROM Borrowings;       
SELECT COUNT(*) AS UnreturnedBooks FROM Borrowings WHERE ReturnDate IS NULL; 
SELECT SUM(FineAmount) AS TotalFines FROM Borrowings;      
SELECT COUNT(DISTINCT Category) AS DistinctCategories FROM Books; 
SELECT COUNT(*) AS MembersNeverBorrowed
FROM Members m
LEFT JOIN Borrowings b ON m.MemberId = b.MemberId
WHERE b.BorrowId IS NULL;

SELECT COUNT(*) AS BooksNeverBorrowed
FROM Books bk
LEFT JOIN Borrowings b ON bk.BookId = b.BookId
WHERE b.BorrowId IS NULL;


SELECT COUNT(*) AS AuthorsWithNoBooks
FROM Authors a
LEFT JOIN Books bk ON a.AuthorId = bk.AuthorId
WHERE bk.BookId IS NULL;


SELECT COUNT(*) AS CrossJoinRows
FROM Members CROSS JOIN Books;