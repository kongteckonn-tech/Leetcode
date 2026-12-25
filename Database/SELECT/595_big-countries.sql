/*
Problem: 595. Big Countries

Pattern:
- Basic SQL Filtering
- WHERE + OR

Approach:
- Select name, population, and area from the World table.
- Find countries with an area greater than or equal to 3,000,000.
- Find countries with a population greater than or equal to 25,000,000.
- Use OR because either condition can be TRUE.

SQL Command:
SELECT name, population, area
FROM World
WHERE area >= 3000000
OR population >= 25000000;

Key Insight:
- SELECT specifies which columns to return.
- FROM specifies the table name.
- WHERE filters records based on conditions.
- >= means greater than or equal to.
- OR requires at least one condition to be TRUE.
- AND requires all conditions to be TRUE.

Example:
Input: World

| name        | continent | area    | population |
|-------------|-----------|---------|------------|
| Afghanistan | Asia      | 652230  | 25500100   |
| Albania     | Europe    | 28748   | 2831741    |
| Algeria     | Africa    | 2381741 | 37100000   |
| Andorra     | Europe    | 468     | 78115      |
| Angola      | Africa    | 1246700 | 20609294   |

Output:
| name        | population | area    |
|-------------|------------|---------|
| Afghanistan | 25500100   | 652230  |
| Algeria     | 37100000   | 2381741 |

Takeaway:
- Use OR when either condition is sufficient.
- Use AND when all conditions must be satisfied.
- Use >= when the boundary value is included.
- Always check whether the question asks for OR or AND.

Complexity:
- Time: O(n), where n is the number of rows.
- Space: O(k), for the returned result.
*/
# Write your MySQL query statement below
select name, population, area from World where area >= 3000000 or population >= 25000000;
