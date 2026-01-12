import 'package:json_annotation/json_annotation.dart';

part 'city.g.dart';

@JsonSerializable()
class City {
  final String sido;
  final String sgg;

  @JsonKey(name: 'eup_myeon')
  final String eupMyeon;

  final String ri;
  final double lat;
  final double lon;

  @JsonKey(includeFromJson: false, includeToJson: false)
  late final String searchKey = "$sido $sgg $eupMyeon $ri".toLowerCase().replaceAll(' ', '');

  String get displayName {
    return ri.isNotEmpty ? ri : eupMyeon.isNotEmpty ? eupMyeon : sgg.isNotEmpty ? sgg : sido;
  }

  City({
    required this.sido,
    required this.sgg,
    required this.eupMyeon,
    required this.ri,
    required this.lat,
    required this.lon,
  });

  factory City.fromJson(Map<String, dynamic> json) => _$CityFromJson(json);

  Map<String, dynamic> toJson() => _$CityToJson(this);
}