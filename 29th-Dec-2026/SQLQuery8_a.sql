SELECT a.AuthorId, a.AuthorName, bk.BookId, bk.BookTitle
FROM Authors a
FULL OUTER JOIN Books bk ON a.AuthorId = bk.AuthorId;

SELECT a.AuthorId, a.AuthorName, bk.BookId, bk.BookTitle
FROM Authors a
FULL OUTER JOIN Books bk ON a.AuthorId = bk.AuthorId
WHERE a.AuthorId IS NULL OR bk.BookId IS NULL;