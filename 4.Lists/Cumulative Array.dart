import 'dart:io';

void main() {
  int num;
  do {
    stdout.write("Enter Number: ");
    num = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

    if (num <= 0) {
      print("ERROR: Number must be greater than zero!!\n");
    }
  } while (num <= 0);

  List<double> arr = [];

  print("Enter values $num one by one");
  for (int i = 0; i < num; i++) {
    stdout.write("Value-${i + 1}: ");
    double val = double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;
    arr.add(val);
  }

  // Dart mein list ko direct print() karne se khud hi [a, b, c] format mein print hota hai
  print("\nEntered Powers array: $arr");

  List<double> cumulative = [];
  double runningSum = 0.0;

  for (double val in arr) {
    runningSum += val;
    cumulative.add(runningSum);
  }

  print("\nCumulative array: $cumulative");
}
