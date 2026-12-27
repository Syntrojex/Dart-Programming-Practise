import 'dart:io';

// Dart mein primitives pass-by-value hote hain, isliye Record (int, int) return kar ke swap karte hain
(int, int) swapping(int a, int b) {
  a = a ^ b;
  b = a ^ b;
  a = a ^ b;
  return (a, b);
}

void main() {
  stdout.write("Enter Number-1: ");
  int num1 = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Enter Number-2: ");
  int num2 = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  print("\nBefore Swap: ");
  print("Number-1: $num1");
  print("Number-2: $num2");

  // Dart 3 destructuring se dono swapped values wapas assign karein
  (num1, num2) = swapping(num1, num2);

  print("\nAfter Swap: ");
  print("Number-1: $num1");
  print("Number-2: $num2");
}
