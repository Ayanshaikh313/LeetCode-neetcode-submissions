# Write your MySQL query statement below
SELECT f.student_id, f.subject, f.score AS first_score  , l.score AS latest_score 
FROM Scores as f
JOIN Scores as l
ON f.student_id = l.student_id AND f.subject = l.subject
WHERE f.exam_date =(
    SELECT MIN(exam_date) FROM Scores
    WHERE student_id = f.student_id AND subject = f.subject
) AND l.exam_date =(
    SELECT MAX(exam_date) FROM Scores
    WHERE student_id = f.student_id AND subject = f.subject
) AND f.exam_date < l.exam_date
AND l.score > f.score
ORDER BY f.student_id , f.subject;

