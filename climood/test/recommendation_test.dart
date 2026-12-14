import 'package:flutter_test/flutter_test.dart';
import 'package:climood/models/weather.dart';
import 'package:climood/logic/recommendation_logic.dart';

void main() {
  // Prueba 1: Clima frío
  test('Clasificación de clima frío', () {
    final weather = Weather(
      temperature: 12,
      weatherCode: 3,
      uvIndex: 0,
    );

    expect(
      RecommendationLogic.classifyWeather(weather),
      'Clima frío',
    );

    expect(
      RecommendationLogic.getTips(weather),
      contains('Utilizar ropa abrigada'),
    );
  });

  // Prueba 2: Clima agradable con radiación UV
  test('Clima agradable con protección solar', () {
    final weather = Weather(
      temperature: 20,
      weatherCode: 0,
      uvIndex: 5,
    );

    expect(
      RecommendationLogic.classifyWeather(weather),
      'Clima agradable',
    );

    expect(
      RecommendationLogic.getTips(weather),
      contains('Utilizar protector solar si existe exposición al sol'),
    );
  });

  // Prueba 3: Lluvia con temperatura elevada
  test('Prioridad de la lluvia sobre la temperatura', () {
    final weather = Weather(
      temperature: 28,
      weatherCode: 61,
      uvIndex: 1,
    );

    expect(
      RecommendationLogic.classifyWeather(weather),
      'Clima lluvioso',
    );

    expect(
      RecommendationLogic.getActivities(weather),
      contains('Escuchar el sonido de la lluvia'),
    );
  });

  // Prueba 4: Datos incompletos
  test('Rechaza datos meteorológicos incompletos', () {
    expect(
      () => Weather.fromJson({
        'temperature_2m': 20,
        'weather_code': 0,
      }),
      throwsFormatException,
    );
  });

  // Prueba 5: Índice UV inválido
  test('Rechaza un índice UV negativo', () {
    expect(
      () => Weather.fromJson({
        'temperature_2m': 20,
        'weather_code': 0,
        'uv_index': -3,
      }),
      throwsFormatException,
    );
  });
}