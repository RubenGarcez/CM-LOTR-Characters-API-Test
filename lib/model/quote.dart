// TODO não esquecer que Quote deve ter um atributo id e outro dialog
class Quote {
    final String id;
    final String dialog;

    Quote({required this.id, required this.dialog});

    factory Quote.fromMap(Map<String, dynamic> map){
      return Quote(
          id:map['id'],
          dialog: map['dialog']
      );
    }
}