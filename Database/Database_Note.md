# SQL Notes

## Syntax
1. **SELECT**:
SELECT *column1*, *column2*, ...
FROM *table name*;

2. **WHERE**:
... WHERE *conditions*;

3. **DISTINCT**:
- remove a duplicate
SELECT DISTINCT *column* FROM *table name*;

4. **ORDER BY**:
SELECT * FROM *table name* ORDER BY *column* (ASC / DESC);

5. **GROUP BY**:
- display non-duplicated column
SELECT *column1* COUNT(*) FROM *table name* GROUP BY *column1*;

6. **COUNT(*)**:
- counts the total number of rows in a group
SELECT COUNT(*) FROM *column*;

7. **HAVING**:
SELECT *column1*, COUNT(*) FROM *table_name* GROUP BY *column1* HAVING COUNT(*) > 2;

8. **LIMITS**:
SELECT * FROM *table_name* LIMIT 5;

## SQL Execution Order
1. FROM
2. WHERE
3. ORDER BY
4. GROUP BY
5. SELECT
6. DISTINCT
7. HAVING
8. LIMIT

## Opearation
1. **AND / OR**:
WHERE *condition1* AND *condition2*
WHERE *condition1* OR *condition2*

2. **AS**:
- Column alias
SELECT *column_name* AS *new name* FROM *table name*;
- Table alias
SELECT *s.name*, *s.age* FORM *Student* AS *s*;

3. **String Length**:
- counts in bytes
LENGTH(*string / varchar*)
- counts in characters
CHAR_LENGTH(*string / varchar*)

## JOIN

SELECT * FROM *table1*
LEFT / INNER / RIGHT JOIN *table2* ON *conditions*;

1. *table1* LEFT JOIN *table2* ON *condition*

![LEFT JOIN](images/LEFT_JOIN.png)

2. *table1* RIGHT JOIN *table2* ON *condition*

![RIGHT JOIN](images/RIGHT_JOIN.png)

3. *table1* INNER JOIN *table2* ON *condition*

![INNER JOIN](images/INNER_JOIN.png)
