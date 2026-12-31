/*
Pattern:
- Backtracking
- Recursion

Approach:
- Explore different combinations using recursion.
- Use startIndex to control the selection range.
- Allow repeated use of the same candidate.
- push_back() to choose an element.
- pop_back() to undo the choice.

Key Insight:
- Combination does not consider order.
- [2,3] and [3,2] are the same combination.
- Pass i instead of i + 1 to allow reuse.
- Each recursive branch must maintain independent state.

Example:
candidates = [2,3,5], target = 8

Output:
[2,2,2,2]
[2,3,3]
[3,5]

Takeaway:
Choose -> Explore -> Undo

Complexity:
- Time: Exponential
- Space: O(target / min(candidates)), excluding output
*/
class Solution {
private:
    void getComs(vector<int>& candidates,
                vector<vector<int>>& ret,
                vector<int>& com,
                int cur,
                int target,
                int startIndex) {
        if (cur == target) {
            ret.push_back(com);
            return;
        }
        if (cur > target)
            return;
        for (int i = startIndex; i < candidates.size(); i++) {
            com.push_back(candidates[i]);
            getComs(candidates, ret, com,
                    cur + candidates[i], target, i);
            com.pop_back();
        }
    }
public:
    vector<vector<int>> combinationSum(vector<int>& candidates, int target){
        vector<vector<int>> ret;
        vector<int> com;
        getComs(candidates, ret, com, 0, target, 0);
        return ret;
    }
};
