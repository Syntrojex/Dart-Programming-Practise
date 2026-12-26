int majorityElement(List<int> nums)
{
    for (int i in nums) {
      int count = 0;
      for (int j in nums) {
        if (i == j) {
          count++;
        }
      }

      if (count > nums.length ~/ 2) {
        return i;
      }
    }

    return -1;
}
