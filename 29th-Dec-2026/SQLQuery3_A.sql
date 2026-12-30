---- Data validation and Select queries


SELECT * FROM Authors


SELECT BookTitle, Price FROM Books

SELECT * FROm Books
WHERE category = 'Fiction';

SELECT * FROM Books
WHERE price > 500;

SELECT * FROM Books
WHERE Price BETWEEN 300 AND 700;

SELECT * FROM Members
WHERE City = 'Hyderabad';

SELECT * FROM Members
WHERE City In ('Hyderabad', 'Chennai');

SELECT MemberName FROm Members
WHERE MemberName LIKE 'A%';

SELECT * FROM Books
WHERE Booktitle Like '%Clean%';

SELECT * FROm Books
WHERE AvailableCopies < 5;


SELECT * FROM Books
WHERE AvailableCopies = 0;

SELECT  * FROM Books
ORDER BY Price DESC;


SELECT DISTINCT Category FROM Books;

SELECT * FROM Books
ORDER BY Price DESC;

SELECT * FROM Members
Where JoiningDate > '2025-06-01';

SELECT * From Borrowings
WHERE DueDate > BorrowDate;

SELECT * FROm Borrowings
WHERE FineAmount > 0;

SELECT * FROM Borrowings
WHERE BorrowDate > '2026-02-01' AND BorrowDate < '2026-02-28';





