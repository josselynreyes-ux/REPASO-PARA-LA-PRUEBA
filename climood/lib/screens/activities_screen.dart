import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../logic/recommendation_logic.dart';
import '../theme/app_colors.dart';

class ActivitiesScreen extends StatelessWidget {
  final Weather weather;

  const ActivitiesScreen({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final classification =
        RecommendationLogic.classifyWeather(weather);

    final activities =
        RecommendationLogic.getActivities(weather);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Encabezado de actividades
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.greenLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.spa_outlined,
                    size: 40,
                    color: AppColors.greenDark,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    classification,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.greenDark,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Actividades recomendadas para ti',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.greenDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Listado de actividades recomendadas
            Expanded(
              child: ListView.builder(
                itemCount: activities.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: AppColors.greenPastel,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.greenLight,
                        child: Icon(
                          Icons.check_circle_outline,
                          color: AppColors.greenDark,
                        ),
                      ),
                      title: Text(
                        activities[index],
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}