SELECT StudentId, StudentName, CourseId, Marks
FROM dbo.Students
ORDER BY Marks DESC;


SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85
ORDER BY Marks DESC;

SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId;

SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';


SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
    ON S.CourseId = C.CourseId
WHERE S.Marks >= 90
ORDER BY S.Marks DESC;


SELECT C.CourseName, S.StudentId, S.StudentName, S.Marks
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId;

SELECT C.CourseId, C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;

SELECT C.CourseName, COUNT(S.StudentId) AS StudentCount
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
    ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName
ORDER BY C.CourseId;

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MAX(Marks) FROM dbo.Students);

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (SELECT MIN(Marks) FROM dbo.Students);

SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks > (SELECT AVG(Marks) FROM dbo.Students)
ORDER BY Marks DESC;

SELECT StudentId, StudentName, Marks
FROM dbo.Students
WHERE CourseId = (
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);

SELECT MAX(Marks) AS SecondHighestMarks
FROM dbo.Students
WHERE Marks < (SELECT MAX(Marks) FROM dbo.Students);

SELECT
    StudentName,
    Marks,
    ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
    RANK()       OVER (ORDER BY Marks DESC)             AS RankNum,
    DENSE_RANK() OVER (ORDER BY Marks DESC)             AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;

SELECT
    StudentName,
    Marks,
    RANK()       OVER (ORDER BY Marks DESC) AS RankNum,
    DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 2
ORDER BY Marks DESC, StudentId;

CREATE UNIQUE CLUSTERED INDEX IX_StudentId
ON dbo.Students(StudentId);

SELECT * FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;

SELECT * FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;