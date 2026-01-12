// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

City _$CityFromJson(Map<String, dynamic> json) => City(
  sido: json['sido'] as String,
  sgg: json['sgg'] as String,
  eupMyeon: json['eup_myeon'] as String,
  ri: json['ri'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
);

Map<String, dynamic> _$CityToJson(City instance) => <String, dynamic>{
  'sido': instance.sido,
  'sgg': instance.sgg,
  'eup_myeon': instance.eupMyeon,
  'ri': instance.ri,
  'lat': instance.lat,
  'lon': instance.lon,
};
