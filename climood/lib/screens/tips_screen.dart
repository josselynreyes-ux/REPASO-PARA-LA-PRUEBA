import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../logic/recommendation_logic.dart';
import '../theme/app_colors.dart';

class TipsScreen extends StatelessWidget {
  final Weather weather;

  const TipsScreen({
    super.key,
    required this.weather,
  });

  // Selecciona un icono relacionado con el consejo
  IconData getTipIcon(String tip) {
    if (tip.contains('protector solar')) {
      return Icons.wb_sunny_outlined;
    }

    if (tip.contains('paraguas')) {
      return Icons.umbrella;
    }

    if (tip.contains('hidratado')) {
      return Icons.water_drop_outlined;
    }

    if (tip.contains('ropa')) {
      return Icons.checkroom;
    }

    if (tip.contains('espacios cerrados')) {
      return Icons.home_outlined;
    }

    return Icons.lightbulb_outline;
  }

  @override
  Widget build(BuildContext context) {
    final tips = RecommendationLogic.getTips(weather);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Encabezado de consejos preventivos
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.purpleLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.health_and_safety_outlined,
                    size: 40,
                    color: AppColors.purpleDark,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Consejos preventivos',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.purpleDark,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Cuida de ti según el clima actual',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.purpleDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Listado de consejos preventivos
            Expanded(
              child: ListView.builder(
                itemCount: tips.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: AppColors.purplePastel,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(15),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.purpleLight,
                        child: Icon(
                          getTipIcon(tips[index]),
                          color: AppColors.purpleDark,
                        ),
                      ),
                      title: Text(
                        tips[index],
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.purpleDark,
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