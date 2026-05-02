class SomeClass {
  static int myProperty = 0;
  static void myMethod() {
    print('Hello, Dart!');
  }
}

class MySingleton {
  MySingleton._();
  static final MySingleton _instance = MySingleton._();
  factory MySingleton() => _instance;
}

class Student {
  final String firstName;
  final String lastName;

  int grade = 0;

  Student({required this.firstName, this.lastName = '', required this.grade});

  // @override
  // String toString() {
  //   return 'Student(firstName: $firstName, lastName: $lastName, grade: $grade)';
  // }

  @override
  String toString() {
    return '${super.toString()}{name: $firstName, lastName: $lastName, grade: $grade}';
  }
}

class Sphere {
  const Sphere({required double radius}) : assert(radius > 0), _radius = radius;

  final double _radius;
  static const double pi = 3.14;

  double get volume => (4 / 3) * pi * _radius * _radius * _radius;
  double get surface => 4 * pi * _radius * _radius;
}

class User1 {
  User1(this.name);
  final String name;
  late final int _secretNumber = _calculateSecret();

  int _calculateSecret() {
    return name.length + 42;
  }
}

class TextWidget {
  String? text;
  bool isLong() {
    if (text == null) {
      return false;
    }
    return text!.length > 100; // error
  }
}

class Name {
  String? givenName;
  String? surName;
  bool? surnameIsFirst;
  Name({this.givenName, this.surName, this.surnameIsFirst = false});
  @override
  String toString() {
    if (surnameIsFirst == true) {
      return '$surName $givenName';
    } else {
      return '$givenName $surName';
    }
  }
}

enum Grade { A, B, C, D, F }

class Person {
  Person(this.givenName, this.surname);
  String givenName;
  String surname;
  String get fullName => '$givenName $surname';
  @override
  String toString() => fullName;
}

class Student1 extends Person {
  Student1(String givenName, String surname) : super(givenName, surname);

  @override
  String get fullName => '$surname, $givenName';

  var grades = <Grade>[];
}

class SomeParent {
  void doSomeWork() {
    print('parent working');
  }
}

class SomeChild extends SomeParent {
  @override
  void doSomeWork() {
    super.doSomeWork();
    print('child doing some other work');
  }
}

class SchoolBandMember extends Student1 {
  SchoolBandMember(super.givenName, super.surname);
  static const minimumPracticeTime = 2;
}

class StudentAthlete extends Student1 {
  StudentAthlete(super.givenName, super.surname);
  bool get isEligible => grades.every((grade) => grade != Grade.F);
}

class Fruit {
  String? color;

  void describeColor() {
    print('The fruit color is $color');
  }
}

class Melon extends Fruit {}

class Watermelon extends Melon {
  @override
  void describeColor() {
    print('The watermelon color is $color, but inside it is red!');
  }
}

class Cantaloupe extends Melon {}

abstract class DataRepository {
  factory DataRepository() => FakeWebServer();
  double? fetchTemperature(String city);
}

class FakeWebServer implements DataRepository {
  @override
  double? fetchTemperature(String city) {
    return 42.0;
  }
}

class Bottle {
  void open() => print('Bottle is open');
  factory Bottle() => SodaBottle();
}

class SodaBottle implements Bottle {
  @override
  void open() {
    print('crackle pop fizzy');
  }
}

mixin Adder {
  void sum({required int a, required int b}) => print(a + b);
}

class Calculator with Adder {}

extension StringEncoding on String {
  String get encoded {
    return _code(1);
  }

  String get decoded {
    return _code(-2);
  }

  String _code(int step) {
    final output = StringBuffer();
    for (final codePoint in runes) {
      output.writeCharCode(codePoint + step);
    }
    return output.toString();
  }
}

extension Cubed on int {
  int get cubed => this * this * this;
}

extension Inttime on int {
  Duration get minutes => Duration(minutes: this);
}