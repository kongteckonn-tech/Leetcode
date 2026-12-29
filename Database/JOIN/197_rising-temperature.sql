/*
LeetCode 197 - Rising Temperature

Pattern:
- SELF JOIN
- Date Comparison

Approach:
- Join the Weather table with itself using two aliases (w1 and w2).
- Match records where w1 is exactly one day after w2.
- Compare their temperatures.
- Return the ID if today's temperature is higher.

SQL Command:
SELECT w1.id
FROM Weather AS w1
JOIN Weather AS w2
ON DATEDIFF(w1.recordDate, w2.recordDate) = 1
WHERE w1.temperature > w2.temperature;

Key Insight:
- SELF JOIN allows us to compare rows within the same table.
- DATEDIFF(date1, date2) calculates the difference in days.
- DATEDIFF(w1.recordDate, w2.recordDate) = 1 means w1 is one day after w2.
- w1.temperature > w2.temperature checks whether the temperature increased.

Example:
- Yesterday: 20°C
- Today: 25°C
- Since 25 > 20, return today's ID.

Takeaway:
- Use SELF JOIN when comparing records within the same table.
- Use DATEDIFF() to identify consecutive dates.

Complexity:
- Time: O(n²) for a general nested-loop join; actual performance depends on indexes and the query optimizer.
- Space: O(n) for the result set in the worst case.
*/
# Write your MySQL query statement below
select w1.id from Weather as w1 join Weather as w2 on datediff(w1.recordDate, w2.recordDate) = 1
where w1.temperature > w2.temperature;
select * from Weather;