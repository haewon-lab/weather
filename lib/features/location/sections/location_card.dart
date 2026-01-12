import 'package:flutter/material.dart';

class LocationWeatherCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;

  const LocationWeatherCard({super.key, required this.data, required this.onTap});

  // 날씨 상태에 따른 배경 그라데이션 반환
  LinearGradient _getGradient(String type) {
    switch (type) {
      case 'sunny':
        return const LinearGradient(
          colors: [Color(0xFF5CA0F2), Color(0xFF3874C6)], // 밝은 파랑
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
      case 'night':
        return const LinearGradient(
          colors: [Color(0xFF2C3E50), Color(0xFF000000)], // 밤하늘색
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
      case 'rain':
        return const LinearGradient(
          colors: [Color(0xFF616161), Color(0xFF424242)], // 회색 (비)
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
      default: // cloudy
        return const LinearGradient(
          colors: [Color(0xFF6E85B2), Color(0xFF3B4A6B)], // 흐림
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 110,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          gradient: _getGradient(data['type']),
          borderRadius: BorderRadius.circular(20),
          // iOS 느낌을 위한 배경 이미지(구름 등)를 넣으려면 DecorationImage를 사용
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 왼쪽: 지역명, 시간
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  data['city'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(offset: Offset(0, 1), blurRadius: 2, color: Colors.black26)],
                  ),
                ),
                Text(
                  data['time'],
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),

            // 오른쪽: 온도, 최고/최저, 상태
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  data['temp'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Row(
                  children: [
                    Text('H:${data['high']}  L:${data['low']}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}