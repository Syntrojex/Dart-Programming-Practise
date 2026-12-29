class Student {

  String name = "";
  int age = 0;

  Student(String studentName, int studentAge) {

    name = studentName;
    age = studentAge;

  }

  void show() {

    print(name);
    print(age);

  }

}

void main() {

  Student s1 = Student("Mustafa",20);

  s1.show();

}
