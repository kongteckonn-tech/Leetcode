/*
LeetCode 1683 - Invalid Tweets

Pattern:
- Filtering rows using WHERE
- Counting string length

Approach:
1. Select tweet_id from Tweets.
2. Use WHERE to filter the content.
3. Return tweets whose content length is greater than 15.

Key Insight:
- LENGTH(content) counts bytes.
- CHAR_LENGTH(content) counts characters.
- Use > 15 to find content exceeding 15 characters.

Example:
SELECT tweet_id
FROM Tweets
WHERE LENGTH(content) > 15;

Takeaway:
- LENGTH() -> Number of bytes.
- CHAR_LENGTH() -> Number of characters.

Complexity:
- Time: O(n) to check all tweets.
- Space: O(1) auxiliary space.
*/
# Write your MySQL query statement below
select tweet_id from Tweets where length(content) > 15;
