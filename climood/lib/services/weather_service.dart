import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  Future<Weather> getWeather(double latitude, double longitude) async {
    // para construir la URL con las coordenadas del usuario
    final url = Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current': 'temperature_2m,weather_code,uv_index',
        'timezone': 'auto',
      },
    );

    try {
      // realizar la consulta a la API
      final response = await http.get(url).timeout(
        const Duration(seconds: 15),
      );

      // verificar el estado de la respuesta
      if (response.statusCode != 200) {
        throw Exception('El servicio meteorológico no está disponible.');
      }

      // convertir la respuesta JSON
      final data = jsonDecode(response.body);
      return Weather.fromJson(data['current']);

    } on TimeoutException {
      throw Exception('La consulta tardó demasiado. Intenta nuevamente.');
    } on http.ClientException {
      throw Exception('No se pudo conectar. Verifica tu conexión a Internet.');
    } on FormatException {
      throw Exception('Se recibieron datos meteorológicos inválidos.');
    } on TypeError {
      throw Exception('Se recibieron datos meteorológicos incompletos.');
    }
  }
}