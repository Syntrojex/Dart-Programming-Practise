int singleNonDuplicate(List<int> nums) {
  for (int i = 0; i < nums.length; i += 2) {
    if (i + 1 < nums.length && nums[i] == nums[i + 1]) {
      continue;
    } else {
      return nums[i];
    }
  }

  return -1;
}

void main() {
  print(singleNonDuplicate([1, 1, 2, 3, 3, 4, 4, 8, 8])); // Output: 2
  print(singleNonDuplicate([3, 3, 7, 7, 10, 11, 11])); // Output: 10
}
