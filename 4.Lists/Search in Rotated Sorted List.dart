class Solution {
  int search(List<int> nums, int target) {
    int start = 0;
    int end = nums.length - 1;

    while (start <= end) {
      // Safe mid formula (start aur end ke sath)
      int mid = start + (end - start) ~/ 2;

      // Agar target mil gaya
      if (nums[mid] == target) {
        return mid;
      }

      // Check karein ke Left half sorted hai ya nahi
      if (nums[start] <= nums[mid]) {
        // Check karein ke target is sorted left half mein aata hai ya nahi
        if (target >= nums[start] && target < nums[mid]) {
          end = mid - 1; // Left mein dhoondein
        } else {
          start = mid + 1; // Right mein dhoondein
        }
      }
      // Agar Left sorted nahi, to Right half lazmi sorted hoga
      else {
        // Check karein ke target is sorted right half mein aata hai ya nahi
        if (target > nums[mid] && target <= nums[end]) {
          start = mid + 1; // Right mein dhoondein
        } else {
          end = mid - 1; // Left mein dhoondein
        }
      }
    }

    return -1; // Target nahi mila
  }
}
