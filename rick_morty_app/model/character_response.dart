import 'package:demo_app_home/features/rick_morty_app/model/character_model.dart';
import 'package:demo_app_home/features/rick_morty_app/model/info_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'character_response.g.dart';

CharacterResponse characterResponseFromJson(String str) => CharacterResponse.fromJson(json.decode(str));

String characterResponseToJson(CharacterResponse data) => json.encode(data.toJson());

@JsonSerializable()
class CharacterResponse {
  @JsonKey(name: "info")
  final Info? info;
  @JsonKey(name: "results")
  final List<Character>? characters;

  CharacterResponse({this.info, this.characters});

  factory CharacterResponse.fromJson(Map<String, dynamic> json) => _$CharacterResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterResponseToJson(this);
}
