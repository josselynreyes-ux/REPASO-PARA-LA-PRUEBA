class Weather {
  final double temperature;
  final int weatherCode;
  final double uvIndex;

  Weather({
    required this.temperature,
    required this.weatherCode,
    required this.uvIndex,
  });

  // para valida y convertir los datos JSON en un objeto Weather
  factory Weather.fromJson(Map<String, dynamic> json) {
    final temperature = json['temperature_2m'];
    final weatherCode = json['weather_code'];
    final uvIndex = json['uv_index'];

    // que los datos sean válidos
    if (temperature is! num ||
        weatherCode is! int ||
        uvIndex is! num ||
        !temperature.isFinite ||
        !uvIndex.isFinite ||
        uvIndex < 0) {
      throw const FormatException('Datos meteorológicos inválidos');
    }

    return Weather(
      temperature: temperature.toDouble(),
      weatherCode: weatherCode,
      uvIndex: uvIndex.toDouble(),
    );
  }
}