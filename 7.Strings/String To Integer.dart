class Solution {
  int myAtoi(String s) {
    // 32-bit integer ki limits
    int maxInt = 2147483647;  // 2^31 - 1
    int minInt = -2147483648; // -2^31

    // 1. Shuru ke extra spaces khatam karein
    s = s.trim();
    if (s.isEmpty) return 0;

    int i = 0;
    int sign = 1;
    int result = 0;

    // 2. Sign (+ ya -) check karein
    if (s[i] == '-' || s[i] == '+') {
      sign = (s[i] == '-') ? -1 : 1;
      i++;
    }

    // 3. Jab tak digits aa rahe hain, number banate jayein
    while (i < s.length) {
      int digit = s.codeUnitAt(i) - '0'.codeUnitAt(0);

      // Agar character digit (0-9) nahi hai to loop rok dein
      if (digit < 0 || digit > 9) break;

      result = result * 10 + digit;

      // 4. Limit se bahar jane par clamp (fix) kar dein
      if (sign * result > maxInt) return maxInt;
      if (sign * result < minInt) return minInt;

      i++;
    }

    return sign * result;
  }
}
