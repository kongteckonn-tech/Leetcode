/*
LeetCode 570 - Managers with at Least 5 Direct Reports

Pattern:
- SELF JOIN
- GROUP BY
- COUNT()
- HAVING

Approach:
- Use SELF JOIN to reference the Employee table twice.
- Use e1 to represent managers and e2 to represent employees.
- Match e1.id with e2.managerId to identify direct reports.
- Group employees by manager ID and manager name.
- Count the number of direct reports for each manager.
- Use HAVING to keep managers with at least 5 direct reports.

SQL Command:
SELECT e1.name
FROM Employee AS e1
INNER JOIN Employee AS e2
    ON e1.id = e2.managerId
    AND e1.id != e2.id
GROUP BY e1.id, e1.name
HAVING COUNT(*) >= 5;

Key Insight:
- SELF JOIN allows us to compare rows within the same table.
- e1 represents the manager.
- e2 represents the employee reporting to the manager.
- e1.id = e2.managerId establishes the manager-employee relationship.
- GROUP BY e1.id, e1.name creates one group per manager.
- COUNT(*) counts the direct reports in each group.
- HAVING filters groups based on aggregate results.
- WHERE filters individual rows before grouping, while HAVING filters groups after grouping.

Example:
- Alice has ID 1.
- Five employees have managerId = 1.
- COUNT(*) = 5.
- Since 5 >= 5, Alice is included in the result.

Takeaway:
- Use SELF JOIN to identify manager-employee relationships.
- Use GROUP BY to group employees under each manager.
- Use COUNT() to calculate the number of direct reports.
- Use HAVING to filter groups based on aggregate conditions.

Complexity:
- Time: O(n²) worst case for a nested-loop self join; actual performance depends on indexes and the query optimizer.
- Space: O(n²) worst case for intermediate join data.
*/
# Write your MySQL query statement below
select e1.name from Employee as e1
inner join Employee as e2
on e1.id = e2.managerId and e1.id != e2.id
group by e1.id, e1.name
having count(*) >= 5;
