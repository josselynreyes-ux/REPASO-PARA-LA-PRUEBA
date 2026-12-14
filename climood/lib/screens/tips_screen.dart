import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../logic/recommendation_logic.dart';

class TipsScreen extends StatelessWidget {
  final Weather weather;

  const TipsScreen({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final tips = RecommendationLogic.getTips(weather);

    return Column(
      children: [
        const SizedBox(height: 20),
        const Text(
          'Consejos preventivos',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text('Prepárate según el clima actual'),
        const SizedBox(height: 15),
        Expanded(
          child: ListView.builder(
            itemCount: tips.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: ListTile(
                  leading: const Icon(Icons.lightbulb_outline),
                  title: Text(tips[index]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}