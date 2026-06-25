// ignore_for_file: constant_identifier_names

import 'package:json_annotation/json_annotation.dart';
import 'package:demo_app_home/features/rick_morty_app/model/enums/enum_values.dart';

enum Species {
  @JsonValue("Alien")
  ALIEN,
  @JsonValue("Human")
  HUMAN,
  @JsonValue("Humanoid")
  HUMANOID,
  @JsonValue("Mythological Creature")
  MYTHOLOGICAL_CREATURE,
}

final speciesValues = EnumValues({
  "Alien": Species.ALIEN,
  "Human": Species.HUMAN,
  "Humanoid": Species.HUMANOID,
  "Mythological Creature": Species.MYTHOLOGICAL_CREATURE,
});
