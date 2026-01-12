import 'package:flutter/material.dart';
import 'package:weather/models/city.dart';

class CurrentWeatherSection extends StatelessWidget {
  final City city;

  const CurrentWeatherSection({super.key, required this.city});

  @override
  Widget build(BuildContext context) {

    final cityName = "";

    return Column(
      children: [
        Text(
          city.displayName,
          style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'Monday, 29 Dec',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        const SizedBox(height: 30),
        const Icon(Icons.cloud, size: 100, color: Colors.white),
        const SizedBox(height: 20),
        const Text(
          '24°',
          style: TextStyle(color: Colors.white, fontSize: 80, fontWeight: FontWeight.w300),
        ),
        const Text(
          'Cloudy',
          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildDetailItem(Icons.air, '5km/h', 'Wind'),
            _buildDetailItem(Icons.water_drop, '42%', 'Humidity'),
            _buildDetailItem(Icons.visibility, '1.2km', 'Visibility'),
          ],
        )
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }
}