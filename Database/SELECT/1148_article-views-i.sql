/*
Pattern:
- Column Alias (Rename Column in Query Output)

Approach:
- Use AS to assign a new name to a column.
- The original database column name remains unchanged.
- Only the displayed result column name is changed.

SQL Command:
SELECT column_name AS new_name
FROM table_name;

Example:
SELECT author_id AS id
FROM Views;

Key Insight:
- AS is used to rename a column in the query result.
- AS is optional, but recommended for readability.
- You can also use an alias in ORDER BY.

Takeaway:
- Use AS when the expected output requires a specific column name.

Complexity:
- Time: O(n)
- Space: O(1)
*/
# Write your MySQL query statement below
select distinct author_id as id from Views where author_id = viewer_id order by id asc;
