import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:weather/models/city.dart';

class CityDataService {
  static final CityDataService _instance = CityDataService._internal();
  factory CityDataService() => _instance;
  CityDataService._internal();

  static List<City> cities = [];
  bool _isLoaded = false;

  Future<void> loadCities() async {
    if (_isLoaded) return;

    try {
      final String jsonString = await rootBundle.loadString('assets/data/korea_juso.json');

      cities = await compute(_parseCities, jsonString);

      _isLoaded = true;
      debugPrint("✅ 도시 데이터 로드 완료");
    } catch (e) {
      print("❌ 도시 데이터 로드 실패: $e");
    }
  }

  static List<City> _parseCities(String jsonString) {
    final List<dynamic> parsedJson = jsonDecode(jsonString);
    return parsedJson.map((json) => City.fromJson(json)).toList();
  }
}