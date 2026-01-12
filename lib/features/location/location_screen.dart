import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:weather/features/detail/detail_screen.dart';
import 'package:weather/features/location/sections/location_card.dart';
import 'package:weather/features/search/city_screen.dart';
import 'package:weather/models/city.dart';

class LocationListScreen extends StatefulWidget {
  const LocationListScreen({super.key});

  @override
  State<LocationListScreen> createState() => _LocationListScreenState();
}

class _LocationListScreenState extends State<LocationListScreen> {

  // 더미 데이터: 실제로는 로컬 DB나 API에서 가져와야 함
  final List<Map<String, dynamic>> savedLocations = [
    {'city': 'Seoul', 'time': '10:20 AM', 'temp': '24°', 'condition': 'Cloudy', 'high': '28°', 'low': '19°', 'type': 'cloudy'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. 헤더 (편집 버튼 등)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.more_horiz_rounded, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),

              // 2. 타이틀
              const Text(
                'Weather',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 15),

              OpenContainer(
                transitionType: ContainerTransitionType.fadeThrough,
                openColor: Colors.black,
                closedColor: Colors.white.withValues(alpha: 0.1),
                closedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                closedElevation: 0,
                closedBuilder: (context, action) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 10),
                      Text('도시 검색', style: TextStyle(color: Colors.grey, fontSize: 16)),
                    ],
                  ),
                ),
                // 2. 클릭 시 열리는 실제 검색 화면
                openBuilder: (context, action) => const CitySearchScreen(),
              ),
              const SizedBox(height: 20),

              // 4. 지역 리스트 (카드 목록)
              Expanded(
                child: ListView.separated(
                  itemCount: savedLocations.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    final location = savedLocations[index];
                    return LocationWeatherCard(
                      data: location,
                      onTap: () {
                        // 상세 화면으로 이동 (지역명 전달)
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WeatherDetailScreen(city: City(sido: "서울", sgg: "", eupMyeon: "", ri: "", lat: 0.0, lon: 0.0), isPreview: false,),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}