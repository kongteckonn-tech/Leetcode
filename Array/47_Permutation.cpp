/*
Problem: LeetCode 46 - Permutations

Pattern:
- Backtracking + DFS
- Generate all possible permutations.

Approach:
- Use path to store the current permutation.
- Use used[] to track whether each number has been selected.
- Loop through nums to explore every possible choice.
- Skip numbers that have already been used.
- After selecting a number:
  1. Push it into path.
  2. Mark used[i] = true.
  3. Recursively explore the next position.
- After recursion:
  1. Remove the last number using pop_back().
  2. Restore used[i] = false.
- Repeat until all possible permutations are generated.

Key Insight:
- Base Case: path.size() == nums.size().
- When all numbers are selected, save path into result and return.
- path stores the current permutation.
- used[] prevents selecting the same number twice in one permutation.
- pop_back() and used[i] = false restore the previous state.
- Backtracking = Choose -> Explore -> Undo.

Example:
nums = [1, 2, 3]

Output:
[
  [1, 2, 3],
  [1, 3, 2],
  [2, 1, 3],
  [2, 3, 1],
  [3, 1, 2],
  [3, 2, 1]
]

Takeaway:
- Choose a number and mark it as used.
- Recursively explore the remaining numbers.
- Undo the choice to explore other possibilities.
- return only ends the current recursive call, not the entire algorithm.
- Always use curly braces {} when multiple statements belong to an if condition.

Complexity:
- Time: O(n * n!) - Generate n! permutations, each containing n elements.
- Auxiliary Space: O(n) - Recursion stack, path, and used[].
- Output Space: O(n * n!).
*/
class Solution {
public:
    void permutation(vector<int> nums, vector<vector<int>> &result, vector<int> &path, vector<bool> &used){
        if (nums.size() == path.size()){
            result.push_back(path);
            return;
        }
        for (int i = 0; i < nums.size(); i++){
            if (used[i]){
                continue;
            }
            path.push_back(nums[i]);
            used[i] = true;
            permutation(nums, result, path, used);
            path.pop_back();
            used[i] = false;
        }
    }
    vector<vector<int>> permute(vector<int>& nums) {
        vector<vector<int>> result;
        vector<int> path;
        vector<bool> used(nums.size(), false);
        permutation(nums, result, path, used);
        return result;
    }
};
