class Solution {
  String getPermutation(int n, int k) {
    List<int> numbers = [];
    int factorial = 1;

    // 1 se n tak numbers ki list banayein aur (n-1)! calculate karein
    for (int i = 1; i < n; i++) {
      factorial *= i;
      numbers.add(i);
    }
    numbers.add(n);

    // 0-based indexing ke liye k ko 1 kam karein
    k = k - 1;
    String ans = "";

    while (true) {
      // Current block ka index nikal kar us number ko answer mein jor dein
      int index = k ~/ factorial;
      ans += numbers[index].toString();

      // Jo number use ho gaya usay list se nikal dein
      numbers.removeAt(index);

      if (numbers.isEmpty) {
        break;
      }

      // Agli position ke liye k aur factorial update karein
      k = k % factorial;
      factorial = factorial ~/ numbers.length;
    }

    return ans;
  }
}
