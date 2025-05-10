import 'package:flutter/material.dart';
import 'package:lotr_characters/model/quote.dart';

class CharacterQuotesPage extends StatelessWidget {
  const CharacterQuotesPage(
      {super.key, required this.quotes, required this.charName});

  final List<Quote> quotes;
  final String charName ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(charName),
        ),
        body: quotes.isEmpty ? Text('No Quotes for You') : buildList());
  }

  Widget buildList() {
    return ListView.builder(
        itemBuilder: (_, index) => ListTile(
              title: Text('${quotes[index].dialog}'),
            ),
        itemCount: quotes.length);
  }
}
