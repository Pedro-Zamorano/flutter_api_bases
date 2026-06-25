import 'package:json_annotation/json_annotation.dart';

part 'info_model.g.dart';

@JsonSerializable()
class Info {
  @JsonKey(name: "count")
  final int? count;
  @JsonKey(name: "pages")
  final int? pages;
  @JsonKey(name: "next")
  final String? next;
  @JsonKey(name: "prev")
  final String? prev;

  Info({this.count, this.pages, this.next, this.prev});

  factory Info.fromJson(Map<String, dynamic> json) => _$InfoFromJson(json);

  Map<String, dynamic> toJson() => _$InfoToJson(this);
}
