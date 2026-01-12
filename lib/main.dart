import 'package:flutter/material.dart';
import 'package:weather/features/location/location_screen.dart';
import 'package:weather/features/search/city_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CityDataService().loadCities();
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: LocationListScreen(),
    );
  }
}