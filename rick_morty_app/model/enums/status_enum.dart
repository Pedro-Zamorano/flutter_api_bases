// ignore_for_file: constant_identifier_names

import 'package:demo_app_home/features/rick_morty_app/model/enums/enum_values.dart';
import 'package:json_annotation/json_annotation.dart';

enum Status {
  @JsonValue("Alive")
  ALIVE,
  @JsonValue("Dead")
  DEAD,
  @JsonValue("unknown")
  UNKNOWN,
}

final statusValues = EnumValues({
  "Alive": Status.ALIVE,
  "Dead": Status.DEAD,
  "unknown": Status.UNKNOWN,
});
