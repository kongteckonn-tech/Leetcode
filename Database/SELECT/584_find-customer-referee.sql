/*
Problem: 584. Find Customer Referee

Pattern:
- Basic SQL Filtering
- WHERE + OR + IS NULL

Approach:
- Select the name column from the Customer table.
- Find customers whose referee_id is not equal to 2.
- Include customers whose referee_id is NULL.
- Use OR because either condition can be TRUE.

SQL Command:
SELECT name
FROM Customer
WHERE referee_id != 2
OR referee_id IS NULL;

Key Insight:
- != means NOT EQUAL.
- IS NULL checks whether a value is NULL.
- IS NOT NULL checks whether a value is NOT NULL.
- OR requires at least one condition to be TRUE.
- NULL cannot be compared using = or !=.
- SQL uses three-valued logic: TRUE, FALSE, UNKNOWN.

Example:
Input:
| id | name | referee_id |
|----|------|------------|
| 1  | Will | NULL       |
| 2  | Jane | NULL       |
| 3  | Alex | 2          |
| 4  | Bill | NULL       |
| 5  | Zack | 1          |
| 6  | Mark | 2          |

Output:
| name |
|------|
| Will |
| Jane |
| Bill |
| Zack |

Takeaway:
- Use != to check values that are not equal.
- Use IS NULL to find NULL values.
- Use OR when either condition is acceptable.
- Remember: NULL is not equal to anything, including NULL.

Complexity:
- Time: O(n), where n is the number of rows.
- Space: O(k), for the returned result.
*/
# Write your MySQL query statement below
select name from Customer where referee_id != 2 or referee_id is NULL;
