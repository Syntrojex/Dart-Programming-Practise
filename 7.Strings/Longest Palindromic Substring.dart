class Solution {
  String longestPalindrome(String s) {
    String longest = "";

    for (int i = 0; i < s.length; i++) {
      String odd = checkPalindrome(s, i, i);
      if (odd.length > longest.length) {
        longest = odd;
      }


      String even = checkPalindrome(s, i, i + 1);
      if (even.length > longest.length) {
        longest = even;
      }
    }

    return longest;
  }

  String checkPalindrome(String s, int left, int right) {
    while (left >= 0 && right < s.length && s[left] == s[right]) {
      left--;
      right++;
    }

    return s.substring(left + 1, right);
  }
}
