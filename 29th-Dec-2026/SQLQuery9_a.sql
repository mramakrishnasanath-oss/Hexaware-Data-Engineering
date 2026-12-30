SELECT m1.MemberName AS Member1, m2.MemberName AS Member2, m1.City
FROM Members m1
INNER JOIN Members m2
    ON m1.City = m2.City AND m1.MemberId < m2.MemberId;

SELECT b1.BookTitle AS Book1, b2.BookTitle AS Book2, b1.AuthorId
FROM Books b1
INNER JOIN Books b2
    ON b1.AuthorId = b2.AuthorId AND b1.BookId < b2.BookId;