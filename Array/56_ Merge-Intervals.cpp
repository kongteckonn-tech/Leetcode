/*
Pattern:
- Sorting + Greedy + Two Pointers

Approach:
- Sort intervals in ascending order.
- Use a single pointer i to traverse intervals.
- Push the current interval into the result vector.
- Move i forward and check whether the next interval overlaps with the last interval in result.
- If overlapping, merge the intervals by updating the start and end boundaries.
- Continue merging until no more overlap exists.
- If no overlap exists, start processing the next interval.

Key Insight:
- Sorting ensures intervals are arranged by starting point.
- ret.back() always represents the current interval being merged.
- Two intervals overlap when:
  - ret.back()[1] >= intervals[i][0]
- Merge by updating:
  - start = min(start1, start2)
  - end = max(end1, end2)
- Using a single pointer avoids unnecessary pointer management.

Example:
- Input: [[1,4], [2,3], [5,7], [6,9]]
- After sorting: [[1,4], [2,3], [5,7], [6,9]]
- Merge [1,4] and [2,3] -> [1,4]
- Merge [5,7] and [6,9] -> [5,9]
- Output: [[1,4], [5,9]]

Takeaway:
- Sort intervals first to simplify overlap detection.
- Always compare the next interval with the last merged interval.
- Use ret.back() to access and update the current merged interval.
- Touching boundaries are also considered overlapping.
- Each interval is processed only once after sorting.

Complexity:
- Time: O(n log n) - Sorting dominates; merging takes O(n).
- Space: O(n) - Result vector stores up to n intervals.
*/
class Solution {
    void mergeBetweenArrs(vector<int>& to, const vector<int>& from) {
        to[0] = min(to[0], from[0]);
        to[1] = max(to[1], from[1]);
    }
public:
    vector<vector<int>> merge(vector<vector<int>>& intervals) {
        vector<vector<int>> ret;
        std::sort(intervals.begin(), intervals.end());
        int i = 0;
        while (i < intervals.size()){
            ret.push_back(intervals[i]);
            i++;
            while (i < intervals.size()
                && ret.back()[1] >= intervals[i][0]){
                mergeBetweenArrs(ret.back(), intervals[i]);
                i++;
            }
        }
        return ret;
    }
};
