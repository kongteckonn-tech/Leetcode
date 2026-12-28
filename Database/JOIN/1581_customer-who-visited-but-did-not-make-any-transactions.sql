/*
LeetCode 1581 - Customer Who Visited but Did Not Make Any Transactions

Pattern:
- LEFT JOIN + IS NULL + GROUP BY + COUNT(*)

Approach:
- Use LEFT JOIN to combine Visits and Transactions.
- Match records using visit_id.
- Use WHERE transaction_id IS NULL to find visits without transactions.
- Use GROUP BY customer_id to group visits by customer.
- Use COUNT(*) to count visits without transactions for each customer.

SQL Command:
SELECT v.customer_id, COUNT(*) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t
ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;

Key Insight:
- LEFT JOIN keeps all records from the left table.
- Unmatched records from the right table contain NULL.
- IS NULL identifies records without a matching transaction.
- GROUP BY groups visits belonging to the same customer.
- COUNT(*) counts the number of unmatched visits in each group.

Example:
- Customer 30 has 2 visits without transactions.
- Output: customer_id = 30, count_no_trans = 2.

Takeaway:
- Use LEFT JOIN + IS NULL to find records that do not have matching records in another table.
- Use GROUP BY + COUNT(*) to count those records for each group.

Complexity:
- Time: O(V + T) approximately, assuming efficient join processing.
- Space: O(V + T) approximately for join/grouping operations.
*/
# Write your MySQL query statement below
select v.customer_id, count(*) as count_no_trans from Visits as v
left join Transactions as t on v.visit_id = t.visit_id where t.transaction_id is null
group by v.customer_id;
