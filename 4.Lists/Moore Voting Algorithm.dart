// Majority Element Problem of Leetcode (Boyer-Moore Voting Algorithm)

int majorityElement(List<int> nums) {
  int freq = 0;
  int ans = 0;

  for (int num in nums) {
    if (freq == 0) {
      ans = num;
    }

    if (ans == num) {
      freq++;
    } else {
      freq--;
    }
  }

  return ans;
}

void main() {
  print(majorityElement([3, 2, 3])); // Output: 3
  print(majorityElement([2, 2, 1, 1, 1, 2, 2])); // Output: 2
}

/*
[2, 2, 1, 1, 1, 2, 2]

ans me at the end of the day majority element khud hi ajay ga 

2 → ans=2, freq=1
2 → same     freq=2
1 → different freq=1
1 → different freq=0
1 → freq=0 → ans=1
1 → same     freq=1
2 → different freq=0
*/
