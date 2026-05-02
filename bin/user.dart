class User {
  static const _anonymousId = 0;
  static const _anonymousName = 'anonymous';
  final String name;
  final int id;

  const User({this.id = _anonymousId, this.name = _anonymousName})
    : assert(id >= 0);
  const User.anonymous() : this();
  String toJson() {
    return '{"id": $id, "name": "$name"}';
  }

  // static method
  static User fromJson(Map<String, Object> json) {
    final userId = json['id'] as int;
    final userName = json['name'] as String;
    return User(id: userId, name: userName);
  }
  @override
  String toString() {
    return 'User(id: $id, name: $name)';
  }
}
