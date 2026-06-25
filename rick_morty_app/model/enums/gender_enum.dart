// ignore_for_file: constant_identifier_names

import 'package:demo_app_home/features/rick_morty_app/model/enums/enum_values.dart';
import 'package:json_annotation/json_annotation.dart';

enum Gender {
  @JsonValue("Female")
  FEMALE,
  @JsonValue("Genderless")
  GENDERLESS,
  @JsonValue("Male")
  MALE,
  @JsonValue("unknown")
  UNKNOWN,
}

final genderValues = EnumValues({
  "Female": Gender.FEMALE,
  "Genderless": Gender.GENDERLESS,
  "Male": Gender.MALE,
  "unknown": Gender.UNKNOWN,
});
