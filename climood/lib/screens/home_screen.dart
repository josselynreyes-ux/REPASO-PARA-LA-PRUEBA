import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../logic/recommendation_logic.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  final Weather weather;
  final VoidCallback onRefresh;

  const HomeScreen({
    super.key,
    required this.weather,
    required this.onRefresh,
  });

  // Selecciona el icono según la condición meteorológica
  IconData getWeatherIcon() {
    final code = weather.weatherCode;

    if (RecommendationLogic.isStorm(code)) {
      return Icons.thunderstorm;
    }

    if (RecommendationLogic.isRainy(code)) {
      return Icons.water_drop;
    }

    if ([71, 73, 75, 77, 85, 86].contains(code)) {
      return Icons.ac_unit;
    }

    if (code == 0 || code == 1) {
      return Icons.wb_sunny;
    }

    if (code == 2) {
      return Icons.wb_cloudy_outlined;
    }

    return Icons.cloud;
  }

  @override
  Widget build(BuildContext context) {
    final description =
        RecommendationLogic.getWeatherDescription(weather.weatherCode);

    final classification =
        RecommendationLogic.classifyWeather(weather);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Tarjeta del clima actual
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: AppColors.greenPastel,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  const Text(
                    'Clima de tu ubicación',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.greenDark,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Icon(
                    getWeatherIcon(),
                    size: 90,
                    color: AppColors.green,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${weather.temperature.toStringAsFixed(1)} °C',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.greenLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      classification,
                      style: const TextStyle(
                        color: AppColors.greenDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tarjeta del índice ultravioleta
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.purplePastel,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.wb_sunny_outlined,
                    color: AppColors.purple,
                    size: 40,
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Text(
                      'Índice UV',
                      style: TextStyle(
                        fontSize: 18,
                        color: AppColors.purpleDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    weather.uvIndex.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.purpleDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Botón para actualizar los datos meteorológicos
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onRefresh,
                icon: const Icon(Icons.refresh),
                label: const Text('Actualizar clima'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.greenDark,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}