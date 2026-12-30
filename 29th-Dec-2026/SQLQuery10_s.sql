SELECT m.MemberName, bk.BookTitle
FROM Members m
CROSS JOIN Books bk;