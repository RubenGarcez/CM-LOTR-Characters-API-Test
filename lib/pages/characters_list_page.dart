import 'package:flutter/material.dart';
import 'package:lotr_characters/model/character.dart';
import 'package:lotr_characters/pages/character_detail_page.dart';
import 'package:provider/provider.dart';

import '../repository/characters_repository.dart';

class CharactersListPage extends StatefulWidget {
  const CharactersListPage({super.key});

  @override
  State<CharactersListPage> createState() => _CharactersListPageState();
}

class _CharactersListPageState extends State<CharactersListPage> {
  List<Character> characters = [];
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: Key('characters-list-page'),
      appBar: AppBar(
        title: Text(
          "Lord of the Rings",
          key: Key('characters-list-title'),
        ),
      ),
      body: isLoading
          ? buildCircularProgressIndicator()
          : characters.isEmpty
          ? buildGetCharactersButton()
          : buildList(),
    );
  }

  Widget buildList() {
    return ListView.separated(
      key: Key('characters-list'),
      itemBuilder: (_, index) => ListTile(
        leading: characters[index].gender == 'Male'
            ? Icon(Icons.man)
            : characters[index].gender == 'Female'
            ? Icon(Icons.woman)
            : null,
        title: Text('${characters[index].name} - ${characters[index].race}'),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CharacterDetailPage(
              characterId: characters[index].id,
            ),
          ),
        ),
      ),
      separatorBuilder: (_, index) => Divider(color: Colors.grey, thickness: 0.5),
      itemCount: characters.length,
    );
  }

  Widget buildCircularProgressIndicator() =>
      Center(child: CircularProgressIndicator());

  Widget buildGetCharactersButton() {
    final repository = context.read<CharactersRepository>();
    return Center(
      key: Key('get-characters-list-btn'),
      child: ElevatedButton(
        onPressed: () async {
          setState(() {
            isLoading = true;
          });

          final result = await repository.getCharacters();

          setState(() {
            characters = result;
            isLoading = false;
          });
        },
        child: Text("Get Characters"),
      ),
    );
  }
}
