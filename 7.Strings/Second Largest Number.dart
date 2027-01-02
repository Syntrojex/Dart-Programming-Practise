class Solution {
  int secondHighest(String s) {
    int first = -1;
    int second = -1;

    for (int i = 0; i < s.length; i++) {
      int code = s.codeUnitAt(i);
      // Check karein ke character '0' (48) se '9' (57) ke darmiyan hai
      if (code >= 48 && code <= 57) {
        int digit = code - 48;
        if (digit > first) {
          second = first;
          first = digit;
        } else if (digit < first && digit > second) {
          second = digit;
        }
      }
    }

    return second;
  }
}
