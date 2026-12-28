/*
LeetCode 1661 - Average Time of Process per Machine

Pattern:
- SELF JOIN
- GROUP BY
- Aggregate Functions (AVG)

Approach:
- Use SELF JOIN to reference the Activity table twice.
- Use act1 for start records and act2 for end records.
- Match records with the same machine_id and process_id.
- Calculate processing time by subtracting start timestamp from end timestamp.
- Group records by machine_id.
- Calculate the average processing time for each machine.
- Round the result to 3 decimal places.

SQL Command:
SELECT
    act1.machine_id,
    ROUND(AVG(act2.timestamp - act1.timestamp), 3) AS processing_time
FROM Activity AS act1
INNER JOIN Activity AS act2
    ON act1.machine_id = act2.machine_id
WHERE act1.process_id = act2.process_id
    AND act1.activity_type = 'start'
    AND act2.activity_type = 'end'
GROUP BY act1.machine_id;

Key Insight:
- SELF JOIN allows us to compare rows within the same table.
- act1 represents the start record.
- act2 represents the end record.
- WHERE ensures both records belong to the same process and have the correct activity types.
- GROUP BY groups complete matched records by machine_id.
- AVG() calculates the average of (end timestamp - start timestamp) within each group.
- AVG() does not average the original start or end timestamps separately.

Example:
- Machine 0:
  - Process 0: 0.812 - 0.100 = 0.712
  - Process 1: 2.520 - 1.000 = 1.520
  - Average: (0.712 + 1.520) / 2 = 1.116

Takeaway:
- Use SELF JOIN to match related records in the same table.
- Use GROUP BY to separate records into groups.
- Use AVG() to calculate the average of an expression within each group.

Complexity:
- Time: O(n²) worst case for a general nested-loop join; actual performance depends on indexes and the query optimizer.
- Space: O(n) worst case for intermediate/result data.
*/
# Write your MySQL query statement below
select act1.machine_id, round(avg(act2.timestamp - act1.timestamp), 3) as processing_time
from activity as act1
inner join activity as act2 on act1.machine_id = act2.machine_id
where act1.process_id = act2.process_id and act1.activity_type = 'start' and act2.activity_type = 'end'
group by act1.machine_id;
