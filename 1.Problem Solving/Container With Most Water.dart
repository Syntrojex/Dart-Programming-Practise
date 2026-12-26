import 'dart:math';

class Solution {
  int maxArea(List<int> height) {
    int maxWater = -1 << 31; // INT_MIN ka Dart equivalent (-2147483648)

    int currWater = 0;

    int left = 0;
    int right = height.length - 1;

    while (left < right) {
      int width = right - left;

      int h = min(height[left], height[right]);

      currWater = width * h;

      maxWater = max(currWater, maxWater);

      if (height[left] < height[right]) {
        left++;
      } else {
        right--;
      }
    }

    return maxWater;
  }
}
