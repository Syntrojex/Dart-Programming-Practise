import 'dart:io';

void main()
{
  List<int> numbers = [];

  int x;
  stdout.write("Enter the Number of Elements: ");
  x = int.parse(stdin.readLineSync()!);

  for (int i = -0; i < x; i++)
  {
    int num = int.parse(stdin.readLineSync()!);
    numbers.add(num);
  }

  print("Entered List is: ");
  print(numbers);

  print("Even Numbers: ");
  var result = numbers.where((n)
  {
    return n % 2 == 0;
  });

  print(result.toList());
}
