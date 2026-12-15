/*
Pattern:
- Intervals / Three-Phase Traversal

Approach:
- Traverse the sorted intervals using three phases:
  1. Add intervals that end before newInterval starts.
  2. Merge all overlapping intervals with newInterval.
  3. Add all remaining intervals.

Key Insight:
- Two intervals overlap when:
  intervals[i][0] <= newInterval[1]
- Merge by updating:
  newInterval[0] = min(newInterval[0], intervals[i][0])
  newInterval[1] = max(newInterval[1], intervals[i][1])
- No sorting is required because intervals are already sorted.
- Each interval is processed exactly once.

Example:
- intervals = [[1,3],[6,9]]
- newInterval = [2,5]
- [1,3] overlaps [2,5], merge into [1,5].
- [6,9] does not overlap, add directly.
- Output = [[1,5],[6,9]]

Takeaway:

- Divide interval insertion into before, overlapping, and after.
- Reuse the interval merging principle from LeetCode 56.
- Pay attention to boundary conditions:
  - Before: end < newInterval start.
  - Overlap: start <= newInterval end.

Complexity:
- Time: O(n) - Each interval is visited once.
- Space: O(n) - Store the resulting intervals.
*/

class Solution {
public:
    vector<vector<int>> insert(vector<vector<int>>& intervals, vector<int>& newInterval) {
        vector<vector<int>> ret;
        int i = 0;
        int n = intervals.size();
        // 1. Add intervals before newInterval
        while (i < n && intervals[i][1] < newInterval[0]) {
            ret.push_back(intervals[i]);
            i++;
        }
        // 2. Merge overlapping intervals
        while (i < n && intervals[i][0] <= newInterval[1]) {
            newInterval[0] = min(newInterval[0], intervals[i][0]);
            newInterval[1] = max(newInterval[1], intervals[i][1]);
            i++;
        }
        ret.push_back(newInterval);
        // 3. Add remaining intervals
        while (i < n) {
            ret.push_back(intervals[i]);
            i++;
        }
        return ret;
    }
};
