class Weather {
  final double temperature;
  final int weatherCode;
  final double uvIndex;

  Weather({
    required this.temperature,
    required this.weatherCode,
    required this.uvIndex,
  });

  // Convierte los datos JSON en un objeto Weather
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      temperature: (json['temperature_2m'] as num).toDouble(),
      weatherCode: json['weather_code'] as int,
      uvIndex: (json['uv_index'] as num).toDouble(),
    );
  }
}