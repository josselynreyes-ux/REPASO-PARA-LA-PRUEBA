// recibir los datos, obtener la clasificacion y mostrar las actividades

import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../logic/recommendation_logic.dart';

class ActivitiesScreen extends StatelessWidget {
  final Weather weather;

  const ActivitiesScreen({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final classification = RecommendationLogic.classifyWeather(weather);
    final activities = RecommendationLogic.getActivities(weather);

    return Column(
      children: [
        const SizedBox(height: 20),
        Text(
          classification,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text('Actividades recomendadas para ti'),
        const SizedBox(height: 15),
        Expanded(
          child: ListView.builder(
            itemCount: activities.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(activities[index]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}