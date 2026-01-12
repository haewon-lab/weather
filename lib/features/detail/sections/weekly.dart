import 'package:flutter/material.dart';

class WeeklyForecastSection extends StatelessWidget {
  const WeeklyForecastSection({super.key});

  @override
  Widget build(BuildContext context) {
    // 리스트뷰가 전체 스크롤 내부에 있으므로 shrinkWrap과 physics 설정 필요
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 7,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        // 더미 요일 데이터
        final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 100,
                child: Text(
                  days[index],
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.water_drop, color: Colors.blueAccent, size: 16),
                  const SizedBox(width: 5),
                  Text('${(index * 10) + 20}%', style: const TextStyle(color: Colors.white70)),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.wb_cloudy, color: Colors.white), // 아이콘 변경 필요
                  const SizedBox(width: 15),
                  Text(
                    '${25 - index}°',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}