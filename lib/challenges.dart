Set<String> getUniqueCharacters(String text) {
  return text.split('').toSet();
}

Map<String, int> characterFrequency(Set<String> setOfCharacters) {
  Map<String, int> characterMap = {};
  for (var element in setOfCharacters) {
    characterMap[element] = (characterMap[element] ?? 0) + 1;
  }
  return characterMap;
}

class User2 {
  String? name;
  int? id;

  User2({this.name, this.id});
}