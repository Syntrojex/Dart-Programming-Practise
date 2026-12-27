import 'dart:io';

int sum(List<int> arr) {
  int s = 0;
  for (int num in arr) {
    s += num;
  }
  return s;
}

void main() {
  stdout.write("Enter the Number of Elements: ");
  int size = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  List<int> array = [];

  print("Enter $size elements: ");
  for (int i = 0; i < size; i++) {
    stdout.write("Element-${i + 1}: ");
    int val = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
    array.add(val);
  }

  print("\nEntered Array is: $array");

  int s = sum(array);

  print("Sum of Array elements: $s");
}
