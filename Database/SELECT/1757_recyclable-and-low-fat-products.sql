/*
Problem: 1757. Recyclable and Low Fat Products

Pattern:
- Basic SQL Filtering
- SELECT + WHERE + AND

Approach:
- Select the product_id column from the Products table.
- Use WHERE to filter records.
- Check whether low_fats = 'Y'.
- Check whether recyclable = 'Y'.
- Use AND because both conditions must be satisfied.

Key Insight:
- SELECT specifies which columns to return.
- FROM specifies the table name.
- WHERE filters rows based on conditions.
- AND requires all conditions to be TRUE.
- Distinguish table names from column names.

Example:
Products:
| product_id | low_fats | recyclable |
|------------|----------|------------|
| 0          | Y        | N          |
| 1          | Y        | Y          |
| 2          | N        | Y          |
| 3          | Y        | Y          |
| 4          | N        | N          |

SQL:
SELECT product_id
FROM Products
WHERE low_fats = 'Y'
AND recyclable = 'Y';

Output:
| product_id |
|------------|
| 1          |
| 3          |

Takeaway:
- Use SELECT to choose columns.
- Use WHERE to filter rows.
- Use AND when all conditions must be satisfied.

Complexity:
- Time: O(n), where n is the number of rows.
- Space: O(k), where k is the number of matching rows returned.
*/
# Write your MySQL query statement below
SELECT product_id from Products where low_fats = 'Y' and recyclable = 'Y';
