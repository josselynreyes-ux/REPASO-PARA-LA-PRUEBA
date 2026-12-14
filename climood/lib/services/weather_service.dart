import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  Future<Weather> getWeather(double latitude, double longitude) async {
    // para construir la URL con las coordenadas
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

    // consultar a la api
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    // verificar si la consulta fue exitosa
    if (response.statusCode != 200) {
      throw Exception('No se pudo obtener la información climática.');
    }

    // Convertir la respuesta JSON
    final data = jsonDecode(response.body);

    return Weather.fromJson(data['current']);
  }
}
