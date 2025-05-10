// TODO não esquecer que Quote deve ter um atributo id e outro dialog
class Quote {
    final String id;
    final String? quote;

    Quote({required this.id, required this.quote});

    factory Quote.fromMap(Map<String, dynamic> map){
      return Quote(
          id:map['id'],
          quote: map['dialog']
      );
    }
}