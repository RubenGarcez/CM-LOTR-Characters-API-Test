import 'dart:convert';

import 'package:lotr_characters/http/http_client.dart';
import 'package:lotr_characters/model/character.dart';

import '../model/quote.dart';

class CharactersRepository {
  final HttpClient _client;

  CharactersRepository({required HttpClient client}) : _client = client;
  List<Character> characters = [];

  Future<List<Character>> getCharacters() async {
    final response = await _client.get(
        url: "https://the-one-api.dev/v2/character",
        headers: {'Authorization': 'Bearer NFq8CE9-Rb9DhyicPeaf'});

    if (response.statusCode == 200) {
      final responseJSON = jsonDecode(response.body);
      List charactersJSON = responseJSON['docs'];

      List<Character> characters = charactersJSON
          .map((characterJSON) => Character.fromMap(characterJSON))
          .toList();

      return characters;
    } else {
      throw Exception('status code: ${response.statusCode}');
    }
  }

  Future<Character> getCharacter(String id) async {
    await Future.delayed(Duration(seconds:2));

    final response = await _client.get(
        url: "https://the-one-api.dev/v2/character/$id",
        headers: {'Authorization': 'Bearer NFq8CE9-Rb9DhyicPeaf'}
    );

    if (response.statusCode == 200) {
      final responseJSON = jsonDecode(response.body);
      List charactersJSON = responseJSON['docs'];

      final characterJSON = charactersJSON[0];

      return Character.fromMap(characterJSON);
    } else {
      throw Exception('status code: ${response.statusCode}');
    }
  }

Future<List<Quote>> getCharacterQuotes(String id) async {
  await Future.delayed(Duration(seconds:2));

  final response = await _client.get(
      url: "https://the-one-api.dev/v2/character/$id/quote",
      headers: {'Authorization': 'Bearer NFq8CE9-Rb9DhyicPeaf'}
  );

  if (response.statusCode == 200) {
    final responseJSON = jsonDecode(response.body);
    List quotesJSON = responseJSON['docs'];

    List<Quote> quotes = quotesJSON
        .map((quoteJSON) => Quote.fromMap(quoteJSON))
        .toList();
    return quotes;
  } else {
    throw Exception('status code: ${response.statusCode}');
  }
}
}
