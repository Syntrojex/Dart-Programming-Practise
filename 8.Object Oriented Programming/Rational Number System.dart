import 'dart:io';

class Rational {
  late int _numerator;
  late int _denominator;

  // Private helper functions
  void _check() {
    while (_denominator == 0) {
      stdout.write("Denominator cannot be zero!! Enter again: ");
      _denominator = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
    }
  }

  void _fixSign() {
    if (_denominator < 0) {
      _numerator = -_numerator;
      _denominator = -_denominator;
    }
  }

  int _gcd(int a, int b) {
    a = (a < 0) ? -a : a;
    b = (b < 0) ? -b : b;
    return b == 0 ? a : _gcd(b, a % b);
  }

  void _reduce() {
    int hcf = _gcd(_numerator, _denominator);
    _numerator ~/= hcf;
    _denominator ~/= hcf;
  }

  // Default & Parameterized Constructor (Optional parameters se 0, 1, ya 2 args handle honge)
  Rational([int num = 0, int den = 1]) {
    _numerator = num;
    _denominator = den;

    _check();
    _fixSign();
    _reduce();
  }

  // Named Copy Constructor (C++ copy constructor ka Dart equivalent)
  Rational.copy(Rational obj) {
    _numerator = obj._numerator;
    _denominator = obj._denominator;
  }

  double toDecimal() {
    return _numerator / _denominator;
  }

  Rational reciprocal() {
    return Rational(_denominator, _numerator);
  }

  void display() {
    print("$_numerator/$_denominator");
  }

  // Arithmetic Operators (+, -, *, /)
  // 'dynamic other' use kiya hai taake Rational aur int dono (jaise r1 + 2) support hon
  Rational operator +(dynamic other) {
    Rational obj = (other is int) ? Rational(other) : other;
    int newNum = _numerator * obj._denominator + obj._numerator * _denominator;
    int newDen = _denominator * obj._denominator;
    return Rational(newNum, newDen);
  }

  Rational operator -(dynamic other) {
    Rational obj = (other is int) ? Rational(other) : other;
    int newNum = _numerator * obj._denominator - obj._numerator * _denominator;
    int newDen = _denominator * obj._denominator;
    return Rational(newNum, newDen);
  }

  Rational operator *(dynamic other) {
    Rational obj = (other is int) ? Rational(other) : other;
    int newNum = _numerator * obj._numerator;
    int newDen = _denominator * obj._denominator;
    return Rational(newNum, newDen);
  }

  Rational operator /(dynamic other) {
    Rational obj = (other is int) ? Rational(other) : other;
    if (obj._numerator == 0) {
      print("Error: Division by zero is not possible!");
      exit(1);
    }
    int newNum = _numerator * obj._denominator;
    int newDen = _denominator * obj._numerator;
    return Rational(newNum, newDen);
  }

  // Comparison Operators (==, <, >, <=, >=)
  // Note: Dart mein == override karne par != khud kaam karta hai
  @override
  bool operator ==(Object other) {
    if (other is! Rational) return false;
    return _numerator * other._denominator == _denominator * other._numerator;
  }

  @override
  int get hashCode => Object.hash(_numerator, _denominator);

  bool operator <(Rational obj) {
    return _numerator * obj._denominator < _denominator * obj._numerator;
  }

  bool operator >(Rational obj) {
    return _numerator * obj._denominator > _denominator * obj._numerator;
  }

  bool operator <=(Rational rhs) {
    return _numerator * rhs._denominator <= _denominator * rhs._numerator;
  }

  bool operator >=(Rational rhs) {
    return _numerator * rhs._denominator >= _denominator * rhs._numerator;
  }

  // Function call operator () -> Dart mein 'call()' method hota hai
  Rational call() {
    if (_numerator == 0) {
      print("Error!");
      return this;
    }
    return Rational(_denominator, _numerator);
  }

  // Stream output (cout << r) ka Dart equivalent: toString()
  @override
  String toString() {
    return "$_numerator/$_denominator";
  }

  // Stream input (cin >> r) ka Dart equivalent: static input method
  static Rational inputRational(String prompt) {
    print(prompt);

    int? num;
    while (num == null) {
      stdout.write("Enter Numerator: ");
      num = int.tryParse(stdin.readLineSync() ?? "");
      if (num == null) print("Invalid input! Enter a valid integer.");
    }

    int? den;
    do {
      stdout.write("Enter Denominator: ");
      den = int.tryParse(stdin.readLineSync() ?? "");
      if (den == null) {
        print("Invalid input! Enter a valid integer.");
      } else if (den == 0) {
        print("Denominator cannot be zero!\n");
      }
    } while (den == null || den == 0);

    return Rational(num, den);
  }
}

void menu() {
  print("============================================");
  print("           Rational Number System           ");
  print("============================================");
  print("1.  Add two rational numbers");
  print("2.  Subtract two rational numbers");
  print("3.  Multiply two rational numbers");
  print("4.  Divide two rational numbers");
  print("5.  Compound assignment operations");
  print("6.  Compare two rational numbers");
  print("7.  Convert to decimal");
  print("8.  Reciprocal(member function)");
  print("9.  Prefix & Postfix Increment");
  print("10. Prefix & Postfix Decrement");
  print("11. Function call operator ()");
  print("12. Operations with integers");
  print("13. Exit");
  print("--------------------------------------------");
}

void main() {
  Rational r1 = Rational.inputRational("Enter first rational Number:");
  Rational r2 = Rational.inputRational("\nEnter second rational Number:");
  Rational result = Rational();

  int? choice;

  do {
    menu();

    do {
      stdout.write("Enter your Choice: ");
      choice = int.tryParse(stdin.readLineSync() ?? "");

      if (choice == null) {
        print("ERROR: You can only enter numbers !!\n");
      } else if (choice <= 0 || choice > 13) {
        print("ERROR: Enter a number between 1 and 13 !!\n");
      }
    } while (choice == null || choice <= 0 || choice > 13);

    switch (choice) {
      case 1:
        print("Addition: ${r1 + r2}");
        break;

      case 2:
        print("Subtraction: ${r1 - r2}");
        break;

      case 3:
        print("Multiplication: ${r1 * r2}");
        break;

      case 4:
        print("Division: ${r1 / r2}");
        break;

      case 5:
        // Dart mein +, -, *, / overload karne par +=, -=, *=, /= khud kaam karte hain!
        result = Rational.copy(r1);
        result += r2;
        print("r1 += r2: $result");

        result = Rational.copy(r1);
        result -= r2;
        print("r1 -= r2: $result");

        result = Rational.copy(r1);
        result *= r2;
        print("r1 *= r2: $result");

        result = Rational.copy(r1);
        result /= r2;
        print("r1 /= r2: $result");
        break;

      case 6:
        print("Equal? ${r1 == r2}");
        print("Not Equal? ${r1 != r2}");
        print("Less? ${r1 < r2}");
        print("Greater? ${r1 > r2}");
        print("Less Equal? ${r1 <= r2}");
        print("Greater Equal? ${r1 >= r2}");
        break;

      case 7:
        print("Decimal of r1: ${r1.toDecimal()}");
        print("Decimal of r2: ${r2.toDecimal()}");
        break;

      case 8:
        print("Reciprocal of r1: ${r1.reciprocal()}");
        print("Reciprocal of r2: ${r2.reciprocal()}");
        break;

      case 9:
        // Dart mein + overload hone ki wajah se ++r1 aur r1++ khud kaam karte hain!
        print("Prefix Increment ++r1: ${++r1}");
        print("Postfix Increment r1++: ${r1++}");
        print("After postfix Increment r1: $r1");
        break;

      case 10:
        // Dart mein - overload hone ki wajah se --r1 aur r1-- khud kaam karte hain!
        print("Prefix decrement --r1: ${--r1}");
        print("Postfix decrement r1--: ${r1--}");
        print("After postfix decrement r1: $r1");
        break;

      case 11:
        // C++ ka r1() Dart mein call() method ke zariye seedha r1() hi chalta hai!
        print("r1(): ${r1()}");
        print("r2(): ${r2()}");
        break;

      case 12:
        print("r1 + 2: ${r1 + 2}");
        break;

      case 13:
        print("\nExited Successfully!!");
        return;
    }
  } while (choice != 13);
}
