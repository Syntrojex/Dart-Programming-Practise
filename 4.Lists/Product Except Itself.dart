List<int> productExceptSelf(List<int> nums) {
  int n = nums.length;
  List<int> ans = List.filled(n, 1);

  // Pehle har index ka left product seedha ans mein store karein
  int leftProduct = 1;
  for (int i = 0; i < n; i++) {
    ans[i] = leftProduct;
    leftProduct *= nums[i];
  }

  // Ab peechay se aate hue right product ko seedha ans ke saath multiply karein
  int rightProduct = 1;
  for (int i = n - 1; i >= 0; i--) {
    ans[i] *= rightProduct;
    rightProduct *= nums[i];
  }

  return ans;
}

void main() {
  print(productExceptSelf([1, 2, 3, 4])); // Output: [24, 12, 8, 6]
  print(productExceptSelf([-1, 1, 0, -3, 3])); // Output: [0, 0, 9, 0, 0]
}
