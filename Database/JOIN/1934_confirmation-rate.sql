/*
LeetCode 1934 - Confirmation Rate

Pattern:
- LEFT JOIN
- GROUP BY
- COUNT()
- CASE WHEN
- Conditional Aggregation

Approach:
- Use LEFT JOIN to combine Signups and Confirmations.
- Match records using user_id.
- Use CASE WHEN to count only confirmed actions.
- COUNT(CASE WHEN ...) ignores NULL values, so only confirmed records are counted.
- COUNT(*) counts all joined rows for each user.
- Divide confirmed records by total confirmation records.
- Use ROUND() to round the result to 2 decimal places.

SQL Command:
SELECT
    s.user_id,
    ROUND(
        COUNT(CASE WHEN c.action = 'confirmed' THEN 1 END) / COUNT(*),
        2
    ) AS confirmation_rate
FROM Signups AS s
LEFT JOIN Confirmations AS c
    ON s.user_id = c.user_id
GROUP BY s.user_id;

Key Insight:
- LEFT JOIN preserves users who have no confirmation records.
- CASE WHEN returns 1 for confirmed actions and NULL otherwise.
- COUNT(expression) ignores NULL values.
- COUNT(*) counts all rows, including the NULL-extended row created by LEFT JOIN.
- If a user has no confirmation records, the numerator is 0 and the denominator is 1, producing 0.
- ROUND(value, 2) keeps 2 decimal places.

Example:
- User 1 has 2 confirmed and 1 timeout action.
  - Confirmation rate = 2 / 3 = 0.67
- User 2 has 1 confirmed and 1 timeout action.
  - Confirmation rate = 1 / 2 = 0.50
- User 3 has no confirmation records.
  - Confirmation rate = 0 / 1 = 0.00

Takeaway:
- Use LEFT JOIN to preserve all users.
- Use CASE WHEN for conditional counting.
- Use COUNT(CASE WHEN ...) to count only matching conditions.
- Use COUNT(*) to count all joined rows.
- Use ROUND() to control decimal precision.

Complexity:
- Time: O(S + C) on average with suitable join indexing; depends on the query execution plan.
- Space: O(S + C) worst case for intermediate join data.
*/
# Write your MySQL query statement below
select s.user_id,
    round(
        (COUNT(CASE WHEN c.action = 'confirmed' THEN 1 END) / count(*)),
        2
    )
as confirmation_rate from Signups as s
left join Confirmations as c
on s.user_id = c.user_id
group by s.user_id;
