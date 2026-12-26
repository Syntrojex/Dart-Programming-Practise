import 'dart:io';

class Student {
  int age = 0;

  // Parameter ki zaroorat nahi 'this' keyword khud current object ko handle karega
  void input() {
    stdout.write("Enter age: ");
    this.age = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
  }

  void compare(Student s2) {
    if (this.age > s2.age) {
      print("S1 is Older");
    } else if (s2.age > this.age) {
      print("S2 is older");
    } else {
      print("Both are of the same age");
    }
  }
}

void main() {
  Student s1 = Student();
  Student s2 = Student();

  print("For s1: ");
  s1.input();

  print("\nFor s2: ");
  s2.input();

  print("");
  s1.compare(s2);
}
