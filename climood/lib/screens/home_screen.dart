import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../logic/recommendation_logic.dart';

class HomeScreen extends StatelessWidget {
  final Weather weather;
  final VoidCallback onRefresh;

  const HomeScreen({
    super.key,
    required this.weather,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Clima de tu ubicación',
            style: TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 20),
          Text(
            '${weather.temperature} °C',
            style: const TextStyle(fontSize: 48),
          ),
          Text(
            RecommendationLogic.getWeatherDescription(weather.weatherCode),
          ),
          Text('Índice UV: ${weather.uvIndex}'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onRefresh,
            child: const Text('Actualizar clima'),
          ),
        ],
      ),
    );
  }
}