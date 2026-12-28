/*
LeetCode 577 - Employee Bonus

Pattern:
- LEFT JOIN
- WHERE
- IS NULL

Approach:
- Use LEFT JOIN to combine Employee and Bonus tables.
- Match employees using empId.
- Filter employees whose bonus is less than 1000 or has no bonus record.
- Return employee names and bonus amounts.

SQL Command:
SELECT e.name, b.bonus
FROM Employee AS e
LEFT JOIN Bonus AS b
    ON e.empId = b.empId
WHERE b.bonus < 1000
    OR b.bonus IS NULL;

Key Insight:
- LEFT JOIN keeps all records from the left table (Employee).
- If no matching record exists in Bonus, its columns become NULL.
- IS NULL checks whether a value is NULL.
- IS NOT NULL checks whether a value is not NULL.
- Do not use = NULL; use IS NULL instead.

Example:
- Employee A has a bonus of 500 → included.
- Employee B has a bonus of 1200 → excluded.
- Employee C has no bonus record → included (NULL).

Takeaway:
- Use LEFT JOIN to preserve all records from the left table.
- Use IS NULL to identify records without a matching row.
- Combine conditions with OR when either condition should qualify.

Complexity:
- Time: O(E + B) on average with suitable join indexing; depends on the query plan.
- Space: O(E + B) worst case for intermediate join data.
*/
# Write your MySQL query statement below
select e.name, b.bonus from Employee as e
left join Bonus as b on e.empId = b.empId
where b.bonus < 1000 or b.bonus is null;
