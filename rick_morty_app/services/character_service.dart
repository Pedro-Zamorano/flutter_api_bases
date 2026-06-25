import 'package:demo_app_home/features/rick_morty_app/api/api_consumer.dart';
import 'package:demo_app_home/features/rick_morty_app/model/character_model.dart';
import 'package:demo_app_home/features/rick_morty_app/model/either/either_model.dart';
import 'package:demo_app_home/features/rick_morty_app/model/either/error_model.dart';

class CharacterService {

  Future<Either<List<Character>>> fetchCharacters() async {
    try {
      final response = await ApiConsumer.instance.charactersApi();

      if (response.characters == null) {
        return Either.left(
          ErrorModel(
            statusCode: '500',
            errorMessage: 'Character is null'
          ),
        );
      }
      
      if (response.characters!.isEmpty) {
        return Either.left(
          ErrorModel(
            statusCode: '500',
            errorMessage: 'Character is empty'
          ),
        );
      }

      final characters = response.characters!;
      return Either.right(characters);

    } on Exception catch (e) {
      return Either.left(
        ErrorModel(
          statusCode: '404',
          errorMessage: e.toString(),
        ),
      );
    }
  }



}