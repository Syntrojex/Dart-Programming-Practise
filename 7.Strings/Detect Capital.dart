class Solution {
  bool detectCapitalUse(String word) {
    // Case 1: Saare letters capital hon (e.g. "USA")
    if (word == word.toUpperCase()) return true;

    // Case 2: Saare letters small hon (e.g. "leetcode")
    if (word == word.toLowerCase()) return true;

    // Case 3: Sirf pehla letter capital aur baqi saare small hon (e.g. "Google")
    String first = word[0];
    String rest = word.substring(1);
    if (first == first.toUpperCase() && rest == rest.toLowerCase()) {
      return true;
    }

    return false;
  }
}
