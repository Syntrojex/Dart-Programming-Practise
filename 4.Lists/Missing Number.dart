int missingNumber(List<int> nums) {
  int n = nums.length;
  int totalSum = n * (n + 1) ~/ 2;
  int presentSum = 0;

  for (int num in nums) {
    presentSum += num;
  }

  return totalSum - presentSum;
}

void main() {
  print(missingNumber([3, 0, 1])); // Output: 2
  print(missingNumber([0, 1])); // Output: 2
  print(missingNumber([9, 6, 4, 2, 3, 5, 7, 0, 1])); // Output: 8
}
