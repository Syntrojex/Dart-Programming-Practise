class Solution {
  String convert(String s, int numRows) {
    // Agar sirf 1 row ho to string waisi hi return kar dein
    if (numRows == 1 || s.length <= numRows) return s;

    // Har row ke liye khali string banayein
    List<String> rows = List.filled(numRows, "");
    int currentRow = 0;
    bool goingDown = false;

    for (int i = 0; i < s.length; i++) {
      rows[currentRow] += s[i];

      // Jab top (0) ya bottom (numRows - 1) par pahunchein to direction palat dein
      if (currentRow == 0 || currentRow == numRows - 1) {
        goingDown = !goingDown;
      }

      // Direction ke hisaab se agay ya peechay barhein
      currentRow += goingDown ? 1 : -1;
    }

    // Saari rows ko aapas mein jor kar return karein
    return rows.join();
  }
}
