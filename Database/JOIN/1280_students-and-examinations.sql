/*
LeetCode 1280 - Students and Examinations

Pattern:
- CROSS JOIN
- LEFT JOIN
- GROUP BY
- COUNT()
- ORDER BY

Approach:
- Use CROSS JOIN to generate every possible student-subject combination.
- Use LEFT JOIN to match each combination with examination records.
- Match records using student_id and subject_name.
- Use COUNT(exam.student_id) to count attended examinations.
- GROUP BY student_id, student_name, and subject_name.
- Use ORDER BY to sort the results by student_id and subject_name.

SQL Command:
SELECT
    stu.student_id,
    stu.student_name,
    sub.subject_name,
    COUNT(exam.student_id) AS attended_exams
FROM Students AS stu
CROSS JOIN Subjects AS sub
LEFT JOIN Examinations AS exam
    ON stu.student_id = exam.student_id
    AND sub.subject_name = exam.subject_name
GROUP BY
    stu.student_id,
    stu.student_name,
    sub.subject_name
ORDER BY
    stu.student_id,
    sub.subject_name;

Key Insight:
- CROSS JOIN creates all possible combinations between two tables.
- LEFT JOIN preserves every student-subject combination, even without matching examination records.
- COUNT(*) counts all rows, including rows containing NULL values.
- COUNT(column) counts only non-NULL values.
- Therefore, COUNT(exam.student_id) returns 0 when a student has not attended an examination.
- GROUP BY combines rows with the same student and subject.
- ORDER BY controls the final output order.

Example:
- Alice attended Math 3 times → attended_exams = 3.
- Alice attended Physics 1 time → attended_exams = 1.
- Alice did not attend Programming → attended_exams = 0.

Takeaway:
- Use CROSS JOIN when every possible combination is required.
- Use LEFT JOIN to preserve unmatched records.
- Use COUNT(column) to count only matching records.
- Use GROUP BY to calculate counts for each combination.
- Use ORDER BY with multiple columns to control sorting priority.

Complexity:
- Let S = number of students, U = number of subjects, E = number of examination records.
- Time: Depends on the join strategy and query execution plan; the intermediate result contains up to S × U combinations.
- Space: O(S × U) for the intermediate grouped result.
*/
# Write your MySQL query statement below
select stu.student_id, stu.student_name, sub.subject_name, count(exam.student_id) as attended_exams
from Students as stu cross join Subjects as sub
left join Examinations as exam
on stu.student_id = exam.student_id and sub.subject_name = exam.subject_name
group by stu.student_id, stu.student_name, sub.subject_name
order by stu.student_id;
