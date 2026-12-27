/*
LeetCode 1378 - Replace Employee ID With The Unique Identifier

Pattern:
- RIGHT JOIN
- Combining two tables
- Using table aliases

Approach:
1. Select unique_id from EmployeeUNI.
2. Select name from Employees.
3. Use RIGHT JOIN to keep all records from Employees.
4. Match both tables using their id columns.

Key Insight:
- RIGHT JOIN returns all rows from the right table.
- If an employee has no matching unique_id, the result will be NULL.
- Table aliases:
    uni = EmployeeUNI
    ee  = Employees

Example:
SELECT uni.unique_id, ee.name
FROM EmployeeUNI AS uni
RIGHT JOIN Employees AS ee
ON uni.id = ee.id;

Takeaway:
- RIGHT JOIN keeps all records from the right table.
- LEFT JOIN can achieve the same result by reversing table order.
- ON specifies the matching condition.

Alternative:
SELECT uni.unique_id, ee.name
FROM Employees AS ee
LEFT JOIN EmployeeUNI AS uni
ON ee.id = uni.id;

Complexity:
- Time: O(n + m) approximately, depending on indexes and execution plan.
- Space: Depends on the JOIN execution strategy.
*/
# Write your MySQL query statement below
select uni.unique_id, ee.name from EmployeeUNI as uni
right join Employees as ee on uni.id = ee.id;
