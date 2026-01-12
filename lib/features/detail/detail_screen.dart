import 'package:flutter/material.dart';
import 'package:weather/common/constants.dart';
import 'package:weather/features/detail/sections/current_weather.dart';
import 'package:weather/features/detail/sections/hourly.dart';
import 'package:weather/features/detail/sections/weekly.dart';
import 'package:weather/models/city.dart';

class WeatherDetailScreen extends StatefulWidget {
  const WeatherDetailScreen({super.key, required this.city, required this.isPreview});

  final City city;
  final bool isPreview;

  @override
  State<WeatherDetailScreen> createState() => _WeatherDetailScreenState();
}

class _WeatherDetailScreenState extends State<WeatherDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A90E2), Color(0xFF002F6C)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 10),
                widget.isPreview ? previewHeader(context) : baseHeader(context),
                // 스크롤 가능한 메인 콘텐츠
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      SizedBox(height: 40),
                      // 2. 현재 날씨 정보
                      CurrentWeatherSection(city: widget.city,),
                      SizedBox(height: 40),

                      // 3. 시간대별 예보 (가로 스크롤)
                      SectionHeader(title: 'Today'),
                      SizedBox(height: 15),
                      HourlyForecastSection(),
                      SizedBox(height: 30),

                      // 4. 주간 예보 (세로 리스트)
                      SectionHeader(title: 'Next 7 Days'),
                      SizedBox(height: 15),
                      WeeklyForecastSection(),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget baseHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          child: Icon(Icons.arrow_back, color: Colors.white),
          onTap: () => Navigator.pop(context),
        )
      ],
    );
  }

  Widget previewHeader(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Material(
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              splashColor: Colors.white.withValues(alpha: 0.1),
              highlightColor: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: const Text(
                  "취소",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              onTap: () => Navigator.pop(context),
            ),
            InkWell(
              splashColor: Colors.white.withValues(alpha: 0.1),
              highlightColor: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: const Text(
                  "추가",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              onTap: () => Navigator.pop(context),
            )
          ],
        ),
      ),
    );

    return SizedBox(
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            child: const Text(
              "취소",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            onTap: () => Navigator.pop(context),
          ),
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              splashColor: Colors.white.withValues(alpha: 0.1),
              highlightColor: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              child: const Text(
                "추가",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ),
          // InkWell(
          //   splashColor: Colors.blue.withValues(alpha: 0.2),
          //   child: const Text(
          //     "추가",
          //     style: TextStyle(color: Colors.white, fontSize: 16),
          //   ),
          //   onTap: () => Navigator.pop(context),
          // ),
        ],
      ),
    );
  }
}