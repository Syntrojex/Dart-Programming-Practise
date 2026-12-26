import 'dart:io';

void main() {
  int rows = 3;
  // Dart mein strings dynamic hoti hain, isliye max column size (cols) ya DMA ki zaroorat nahi
  List<String> arr = [];

  // Input
  for (int i = 0; i < rows; i++) {
    stdout.write("Enter string for row $i: ");
    String input = stdin.readLineSync() ?? "";
    arr.add(input);
  }

  // Display
  print("\n2D Char Array:");
  for (int i = 0; i < rows; i++) {
    print(arr[i]);
  }
}
