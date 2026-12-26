import 'dart:io';

void input(List<List<int>> arr, int size) {
  print("\nEnter Elements in [$size x $size] Grid: ");
  for (int i = 0; i < size; i++) {
    for (int j = 0; j < size; j++) {
      stdout.write("Enter at [$i][$j]: ");
      arr[i][j] = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
    }
  }
}

void display(List<List<int>> arr, String title) {
  print("\n$title:");
  for (int i = 0; i < arr.length; i++) {
    print("{${arr[i].join(', ')}}");
  }
}

List<List<int>> transposeArray(List<List<int>> arr, int size) {
  List<List<int>> trans = List.generate(size, (_) => List.filled(size, 0));

  for (int i = 0; i < size; i++) {
    for (int j = 0; j < size; j++) {
      trans[j][i] = arr[i][j];
    }
  }

  return trans;
}

void main() {
  int size;
  do {
    stdout.write("Enter The size of Grid: ");
    size = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

    if (size <= 0) {
      print("ERROR: Grid Size must be greater than 0!!!\n");
    }
  } while (size <= 0);

  // Dynamic 2D List initialization
  List<List<int>> grid = List.generate(size, (_) => List.filled(size, 0));

  input(grid, size);
  display(grid, "Entered Grid is");

  List<List<int>> transpose = transposeArray(grid, size);
  display(transpose, "Transposed Grid is");
}
