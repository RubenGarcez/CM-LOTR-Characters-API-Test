import 'package:flutter/material.dart';
import 'package:lotr_characters/pages/character_quotes_page.dart';
import 'package:lotr_characters/repository/characters_repository.dart';
import 'package:provider/provider.dart';

import '../model/character.dart';
import '../model/quote.dart';

class CharacterDetailPage extends StatefulWidget {
  const CharacterDetailPage({super.key, required this.characterId});

  final String characterId;

  @override
  State<CharacterDetailPage> createState() => _CharacterDetailPageState();
}

class _CharacterDetailPageState extends State<CharacterDetailPage> {
  final String currentId = "";

  @override
  Widget build(BuildContext context) {
    final repository = context.read<CharactersRepository>();

    return Scaffold(
      key: Key('characters-detail-page'),
        appBar: AppBar(
          title: Text(widget.characterId, key: Key('character-detail-title'),),
        ),
        body: Center(
          child: FutureBuilder(
            future: repository.getCharacter(widget.characterId),
              builder: (_, snapshot,) {
              if(snapshot.connectionState != ConnectionState.done){
                return CircularProgressIndicator();
              }else{
                if(snapshot.hasError){
                  return Text('Error');
                }else{
                  return buildCharacter(snapshot.data!);
                }
              }
          }),
        ));
  }

  Widget buildCharacter(Character character) {
    return Column(
            children: [
              Image(
                width: 150,
                image: NetworkImage(
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/One_Ring_Blender_Render.png/250px-One_Ring_Blender_Render.png'),
              ),
              Text(
                character.name,
                style: TextStyle(fontSize: 40),
              ),
              Text(
                'Born on ${character.birth}',
                style: TextStyle(fontSize: 40),
              ),
              Text(
                'Died on ${character.death ?? "Chuck Norris' backyard"}',
                style: TextStyle(fontSize: 40),
                key: Key('character-detail-died-on'),
              ),
              buildGetQuoteButton(character.id, character.name)
            ],
          );
  }
  Widget buildGetQuoteButton(String id, String charName) {
    final repository = context.read<CharactersRepository>();
    return Center(
      key: Key('get-character-detail-quotes-btn'),
      child: ElevatedButton(
          onPressed: () async{
            List<Quote> quotes = await repository.getCharacterQuotes(id);
            Navigator.push(
                context,
                MaterialPageRoute(
                builder: (context) =>
                CharacterQuotesPage(quotes: quotes, charName: charName,)
                )
            );
          },
          child: Text("Get Character Quotes")),
    );
  }
}
