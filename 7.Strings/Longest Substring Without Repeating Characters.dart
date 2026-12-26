class Solution {
  int lengthOfLongestSubstring(String s) {
    Map<String, int> lastSeen = {};
    int maxLength = 0;
    int left = 0;

    for (int right = 0; right < s.length; right++) {
      String currentChar = s[right];

      if (lastSeen.containsKey(currentChar) && lastSeen[currentChar]! >= left) {
        left = lastSeen[currentChar]! + 1;
      }

      lastSeen[currentChar] = right;
      maxLength = max(maxLength, right - left + 1);
    }

    return maxLength;
  }
}
