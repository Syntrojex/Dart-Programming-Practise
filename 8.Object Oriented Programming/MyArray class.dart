import 'dart:io';

class MyArray {
  late int _size;
  late List<int> _data;

  // 1. Default Constructor
  MyArray() {
    _size = 0;
    _data = [];
  }

  // 2. Parameterized Constructor (Named constructor in Dart)
  MyArray.withSize(int s) {
    _size = s;
    _data = List.filled(_size, 0);
  }

  // 3. Constructor with Array/List
  MyArray.fromList(List<int> arr) {
    _size = arr.length;
    _data = List<int>.from(arr);
  }

  // 4. Copy Constructor
  MyArray.copy(MyArray obj) {
    _size = obj._size;
    _data = List<int>.from(obj._data);
  }

  int get size => _size;

  // Indexing Operators: [] and []=
  int operator [](int i) => _data[i];
  void operator []=(int i, int value) => _data[i] = value;

  // Pre-increment (++obj) equivalent
  MyArray preIncrement() {
    for (int i = 0; i < _size; i++) {
      _data[i]++;
    }
    return this;
  }

  // Post-increment (obj++) equivalent (purani copy return karta hai)
  MyArray postIncrement() {
    MyArray temp = MyArray.copy(this);
    for (int i = 0; i < _size; i++) {
      _data[i]++;
    }
    return temp;
  }

  // Equality Operator (==)
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MyArray || _size != other._size) return false;

    for (int i = 0; i < _size; i++) {
      if (_data[i] != other._data[i]) return false;
    }
    return true;
  }

  // Merge Arrays (o1 + o2) OR Add Scalar (o1 + 2)
  MyArray operator +(Object other) {
    if (other is MyArray) {
      return MyArray.fromList([..._data, ...other._data]);
    } else if (other is int) {
      return MyArray.fromList(_data.map((e) => e + other).toList());
    }
    throw ArgumentError("Unsupported operand type");
  }

  // Input Method (cin >> obj equivalent)
  void input() {
    stdout.write("Enter size: ");
    _size = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
    _data = [];

    print("Enter elements:");
    for (int i = 0; i < _size; i++) {
      int val = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
      _data.add(val);
    }
  }

// Helper for "2 + o1" (Dart mein int ke upar left-hand operator overload nahi hota)
MyArray addScalarToArray(int val, MyArray obj) {
  return obj + val;
}

void main() {
  MyArray o1 = MyArray();
  MyArray o2 = MyArray.withSize(2);

  print("Enter Data: ");
  o1.input();
  o2.input();

  print("\nObject1: \n$o1\nObject2: \n$o2");

  print("\nIncrementing Object 1(Post Increment)");
  print("\nReturned Value After Incrementing\n${o1.postIncrement()}");
  o2.preIncrement();

  print("\nObject1: \n$o1\nObject2: \n$o2");

  stdout.write("\nEnter Size of Array\n");
  int size = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  while (size <= 0) {
    stdout.write("Error: Enter again\n");
    size = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
  }

  List<int> arr = [];
  for (int i = 0; i < size; i++) {
    stdout.write("Enter Data in $i index of Array\n");
    int val = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
    arr.add(val);
  }

  MyArray o3 = MyArray.fromList(arr);
  MyArray o4 = MyArray.copy(o3);
  MyArray o5 = MyArray();

  if (o3 == o4) {
    print("\nObject 3 and 4 are the same");
  } else {
    print("\nObject 3 and 4 are not same");
  }

  if (o2 != o1) {
    print("\nObject 1 and 2 are not same");
  } else {
    print("\nObject 1 and 2 are the same");
  }

  print("\nObject3: \n$o3\nObject4: \n$o4");

  // 2 + o1
  o4 = addScalarToArray(2, o1);
  print("\nObject4: \n$o4");

  // o2 + o3
  o5 = o2 + o3;
  print("\nObject5: \n$o5");

  print("\nSum of Object 1 & 2: \n${o2 + o1}");
}
