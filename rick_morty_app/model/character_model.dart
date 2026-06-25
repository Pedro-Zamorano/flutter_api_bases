import 'package:demo_app_home/features/rick_morty_app/model/enums/gender_enum.dart';
import 'package:demo_app_home/features/rick_morty_app/model/enums/species_enum.dart';
import 'package:demo_app_home/features/rick_morty_app/model/enums/status_enum.dart';
import 'package:demo_app_home/features/rick_morty_app/model/location_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'character_model.g.dart';

@JsonSerializable()
class Character {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "status")
  final Status? status;
  @JsonKey(name: "species")
  final Species? species;
  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "gender")
  final Gender? gender;
  @JsonKey(name: "origin")
  final Location? origin;
  @JsonKey(name: "location")
  final Location? location;
  @JsonKey(name: "image")
  final String? image;
  @JsonKey(name: "episode")
  final List<String>? episode;
  @JsonKey(name: "url")
  final String? url;
  @JsonKey(name: "created")
  final DateTime? created;

  Character({
    this.id,
    this.name,
    this.status,
    this.species,
    this.type,
    this.gender,
    this.origin,
    this.location,
    this.image,
    this.episode,
    this.url,
    this.created,
  });

  factory Character.fromJson(Map<String, dynamic> json) => _$CharacterFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterToJson(this);
}
