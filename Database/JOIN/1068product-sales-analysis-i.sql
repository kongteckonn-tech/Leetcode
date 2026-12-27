/*
LeetCode 1068 - Product Sales Analysis I

Pattern:
- INNER JOIN
- Combining two tables
- Table aliases

Approach:
1. Select product_name from Product.
2. Select year and price from Sales.
3. Use INNER JOIN to combine Sales and Product.
4. Match both tables using product_id.

Key Insight:
- Sales contains product_id, year and price.
- Product contains product_id and product_name.
- product_id is the common column (JOIN key).
- INNER JOIN returns only matching records.

Example:
SELECT p.product_name, s.year, s.price
FROM Sales AS s
INNER JOIN Product AS p
ON s.product_id = p.product_id;

Takeaway:
- JOIN combines related data from multiple tables.
- ON specifies the matching condition.
- Use table aliases to make SQL queries shorter.

Complexity:
- Time: Depends on table size, indexes and execution plan.
- Space: Depends on the JOIN execution strategy.
*/
# Write your MySQL query statement below
select p.product_name, s.year, s.price from Sales as s
inner join Product as p on s.product_id = p.product_id;
