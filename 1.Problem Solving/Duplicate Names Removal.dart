import 'dart:io';

List<String> removeDuplicate(List<String> names) {
  List<String> uniqueNames = [];

  for (String name in names) {
    // Dart mein strings direct '==' se value compare hoti hain (strcmp ki zaroorat nahi)
    if (!uniqueNames.contains(name)) {
      uniqueNames.add(name);
    }
  }

  return uniqueNames;
}

void main() {
  stdout.write("Enter number of names (rows): ");
  int rows = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  List<String> names = [];

  print("Enter names:");
  for (int i = 0; i < rows; i++) {
    String input = stdin.readLineSync() ?? "";
    names.add(input);
  }

  print("\nEntered names:");
  for (String name in names) {
    print(name);
  }

  names = removeDuplicate(names);

  print("\nAfter removal of duplicates:");
  for (String name in names) {
    print(name);
  }
}
