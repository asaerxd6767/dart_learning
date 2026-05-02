import 'package:dart_learn/challenges.dart';
import 'student.dart';
import 'package:dart_learn/animals.dart';
import 'user.dart';
import 'package:dart_learn/notes.dart';
import 'classes.dart';
import 'linked_list.dart';
import 'dart:math';
import 'my_challenges.dart';

Future<void> main() async {
  final map = {'id': 1, 'name': 'Asser'};
  final ob = Students.fromJon(map);

  print(ob.toString());

  print(ob.name);
  print(ob.id);

  final email = Email('Asser@hello');
  print(email.value);

  final manda = User.fromJson(map);

  print(manda.toString());

  final ernie = Student(firstName: 'ernie', lastName: 'Mohammed', grade: 1),
      bert = Student(firstName: 'bert', grade: 2);

  print(ernie.toString());
  print(bert.toString());

  final mat = Sphere(radius: 12);
  print(mat.volume);
  print(mat.surface);

  String? name;
  print(name?.length);
  name = 'Ray';
  print(name.length);
  bool itemIsBeautiful = isBeautiful('flower') as bool;
  print(itemIsBeautiful);

  LinkedList1<int> list1 = LinkedList1();
  list1.addFirst(12);
  list1.addFirst(13);

  list1.displayList();

  int random = randomThings() ?? 0;
  print(random);

  List<String> months = [];
  months.add('jan');
  months.add('feb');
  months.add('mar');
  months.add('april');
  months.add('may');
  months.add('june');
  months.add('july');
  months.add('august');
  months.add('september');
  months.add('october');
  months.add('november');
  months.add('december');

  print(months);

  var monthsImmutable = List.unmodifiable(months);
  var monthsUpper = [for (var month in months) month.toUpperCase()];
  print(monthsImmutable);
  print(monthsUpper);
  final user = <String, String>{
    'name': 'asser',
    'profession': 'dev',
    'country': 'egypt',
    'city': 'minya',
  };
  print(user);
  user['city'] = 'Toronto';
  user['country'] = 'Canada';
  print(user);

  user.forEach((key, value) => print('$key: $value'));
  const numbers = [1, 2, 3, 4];
  final List<int> squares = numbers.map((number) => number * number).toList();

  print(squares);

  const desserts = ['cake', 'pie', 'donuts', 'brownies'];
  final bigTallDesserts = desserts
      .where((dessert) => dessert.length > 5)
      .map((dessert) => dessert.toUpperCase());

  print(bigTallDesserts.toList());

  final scores = [89, 77, 46, 93, 82, 67, 32, 88];
  scores.sort();
  print(scores);
  final pass = scores.where((score) => score >= 80 && score <= 90).toList();

  print(pass);

  // Challenge 1: Unique Characters
  const paragraph = 'The quick brown fox jumps over the lazy dog';
  final uniqueChars = getUniqueCharacters(paragraph);
  print('Unique characters: $uniqueChars');

  print(characterFrequency(uniqueChars));

  final userList = <User2>[];
  userList.add(User2(name: 'asser', id: 1));
  userList.add(User2(name: 'manda', id: 2));
  userList.add(User2(name: 'bert', id: 3));
  userList.add(User2(name: 'ernie', id: 4));

  final usersMap = convertUserToMap(userList);
  print('Converted users map: $usersMap');

  final jon = Person('Jon', 'Snow');
  final jane = Student1('Jane', 'Snow');
  print(jon.fullName);
  print(jane.fullName);

  final historyGrade = Grade.B;
  jane.grades.add(historyGrade);
  print(jane.grades);

  final child = SomeChild();
  child.doSomeWork();

  final jessie = SchoolBandMember('Jessie', 'Jones');
  final marty = StudentAthlete('Marty', 'McFly');

  print(jessie.fullName);
  print(marty.fullName);

  final students = [jane, jessie, marty];

  final watermelon = Watermelon()..color = 'green';
  watermelon.describeColor();

  Animal animal = Platypus();
  animal.eat();
  animal.move();
  // animal.layEggs();

  final repository = DataRepository();
  final temperature = repository.fetchTemperature('Manila');
  print(temperature);

  final bottle = Bottle();
  bottle.open();

  final platypus = Platypus();
  final robin = Robin();
  platypus.layEggs();
  robin.layEggs();

  final calculator = Calculator();
  calculator.sum(a: 1, b: 2);

  final encode = 'abc'.encoded;
  print('encoded: $encode');

  final decode = encode.decoded;
  print('Decoded: $decode');

  final platypuses = [
    Platypus(weight: 10),
    Platypus(weight: 5),
    Platypus(weight: 15),
  ];
  print('Original platypuses: $platypuses');
  platypuses.sort();
  print('Sorted platypuses: $platypuses');

  final pi = 3.14159;
  print(pi.roundTo(2));

  final data = Database();
  data.save();

  final money1 = Money(amount: 10, currency: 'USD');
  final money2 = Money(amount: 20, currency: 'USD');
  final money3 = Money(amount: 10, currency: 'UAE');
  final money = money1 + money2;
  print('money: ${money.amount}, ${money.currency}');

  NetworkState net = NetworkState.error;
  print(net.description);
  print(net.isFinalState);
  // print(money1 + money3);

  print(
    'Uif!tfdsfu!up!mfbsojoh!Ebsu!xfmm!jt!up!dg"ewtkqwu"cpf"lwuv"vt{"vjkpiu0"'
        .decoded,
  );

  print('Before the future');
  try {
    final value = await Future<int>.delayed(Duration(seconds: 1), () => 42);
    print('Value: $value');
  } catch (error) {
    print(error);
  } finally {
    print('Future is complete');
  }
  print('After the future');
}

Map<int, String> convertUserToMap(List<User2> users) {
  Map<int, String> userMap = {};
  for (var user in users) {
    final id = user.id;
    final name = user.name;
    if (id != null && name != null) {
      userMap[id] = name;
    }
  }
  return userMap;
}

bool? isBeautiful(String? item) {
  if (item == 'flower') {
    return true;
  } else if (item == 'garbage') {
    return false;
  }
  return null;
}

int? randomThings() {
  return Random().nextBool() ? 42 : null;
}
