import 'package:flutter/material.dart';
import 'package:lotr_characters/model/quote.dart';

class CharacterQuotesPage extends StatelessWidget {
  const CharacterQuotesPage(
      {super.key, required this.quotes, required this.charName});

  final List<Quote> quotes;
  final String charName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: Key('characters-quotes-page'),
        appBar: AppBar(
          title: Text(charName, key: Key('characters-quotes-title'),),
        ),
        body: quotes.isEmpty ? Text('No quotes for you',
          key: Key('characters-quotes-empty'),) : buildList());
  }

  Widget buildList() {
    return ListView.builder(
      key: Key('characters-quotes-list'),
        itemBuilder: (_, index) =>
            ListTile(
              title: Text('${quotes[index].dialog}'),
            ),
        itemCount: quotes.length);
  }
}
