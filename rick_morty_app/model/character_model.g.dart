// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Character _$CharacterFromJson(Map<String, dynamic> json) => Character(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  status: $enumDecodeNullable(_$StatusEnumMap, json['status']),
  species: $enumDecodeNullable(_$SpeciesEnumMap, json['species']),
  type: json['type'] as String?,
  gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
  origin: json['origin'] == null
      ? null
      : Location.fromJson(json['origin'] as Map<String, dynamic>),
  location: json['location'] == null
      ? null
      : Location.fromJson(json['location'] as Map<String, dynamic>),
  image: json['image'] as String?,
  episode: (json['episode'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  url: json['url'] as String?,
  created: json['created'] == null
      ? null
      : DateTime.parse(json['created'] as String),
);

Map<String, dynamic> _$CharacterToJson(Character instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'status': _$StatusEnumMap[instance.status],
  'species': _$SpeciesEnumMap[instance.species],
  'type': instance.type,
  'gender': _$GenderEnumMap[instance.gender],
  'origin': instance.origin,
  'location': instance.location,
  'image': instance.image,
  'episode': instance.episode,
  'url': instance.url,
  'created': instance.created?.toIso8601String(),
};

const _$StatusEnumMap = {
  Status.ALIVE: 'Alive',
  Status.DEAD: 'Dead',
  Status.UNKNOWN: 'unknown',
};

const _$SpeciesEnumMap = {
  Species.ALIEN: 'Alien',
  Species.HUMAN: 'Human',
  Species.HUMANOID: 'Humanoid',
  Species.MYTHOLOGICAL_CREATURE: 'Mythological Creature',
};

const _$GenderEnumMap = {
  Gender.FEMALE: 'Female',
  Gender.GENDERLESS: 'Genderless',
  Gender.MALE: 'Male',
  Gender.UNKNOWN: 'unknown',
};
