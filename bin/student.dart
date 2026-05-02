class Students {
  final String _name;
  final int _id;

  String get name => _name;
  int get id => _id;

  const Students({required String name, required int id})
    : _name = name,
      _id = id;

  const Students.graduate() : this(name: 'graduated', id: 0);

  // factory named constructor
  factory Students.undergraduate() {
    return Students(name: 'Asser', id: 10);
  }

  // factory named constructor
  factory Students.fromJson(Map<String, Object> json) {
    final studentId = json['id'] as int;
    final studentName = json['name'] as String;
    return Students(name: studentName, id: studentId);
  }

  Students.fromJon(Map<String, Object> json)
    : _name = json['name'] as String,
      _id = json['id'] as int;


  @override
  String toString() {
    return 'Students(name: $_name, id: $_id)';
  }
}

class Email {
  final String value;
  Email(this.value);
}