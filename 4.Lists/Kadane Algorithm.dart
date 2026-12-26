import 'dart:math';

// Leetcode Maximum Sub Array Sum

class Solution {
  int maxSubArray(List<int> nums) {
    int currSum = 0;
    int maxSum = -1 << 31;

    for (int i in nums) {
      currSum += i;

      maxSum = max(currSum, maxSum);

      if (currSum < 0) {
        currSum = 0;
      }
    }

    return maxSum;
  }
}
