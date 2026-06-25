import 'dart:convert';

import 'package:demo_app_home/features/rick_morty_app/api/endpoints.dart';
import 'package:demo_app_home/features/rick_morty_app/utils/app_logger_util.dart';
import 'package:http/http.dart' as http;
import 'package:demo_app_home/features/rick_morty_app/model/character_response.dart';

class ApiConsumer {
  static ApiConsumer instance = ApiConsumer();

  Future<CharacterResponse> charactersApi() async {
    final uri = Uri.parse(Endpoints.instance.charactersUrl);

    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception('Bad response');
      }

      AppLogger.log.d(jsonDecode(response.body));

      return characterResponseFromJson(response.body);
    } catch (e) {
      throw Exception('Response error');
    }
  }
}
