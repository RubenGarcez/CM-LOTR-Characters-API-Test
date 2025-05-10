// TODO não esquecer que Character deve ter um atributo race
class Character {
  final String id;
  final String? birth;
  final String? death;
  final String? gender;
  final String name;
  final String? race;

  Character(
      {required this.id,
      this.birth,
      this.death,
      this.gender,
        this.race,
      required this.name});

  factory Character.fromMap(Map<String, dynamic> map) {
    return Character(
      id: map['_id'],
      birth: map['birth'],
      death: map['death'],
      gender: map['gender'],
      name: map['name'],
      race: map['race']
    );
  }
  @override
  String toString() => '$name - $race';
}
