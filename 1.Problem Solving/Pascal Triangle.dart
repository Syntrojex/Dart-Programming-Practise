class Solution {
  List<List<int>> generate(int numRows) {
    List<List<int>> triangle = [];

    for (int i = 0; i < numRows; i++) {
      // Har row ko 1 se fill karein (size i + 1)
      List<int> row = List.filled(i + 1, 1);

      // Pehla (0) aur aakhri (i) element 1 hi rahega, darmiyan wale calculate karein
      for (int j = 1; j < i; j++) {
        row[j] = triangle[i - 1][j - 1] + triangle[i - 1][j];
      }

      triangle.add(row);
    }

    return triangle;
  }
}
