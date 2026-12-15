// aplicar las recomendaciones de acuerdo al clima


import '../models/weather.dart';
import '../data/activities_data.dart';

class RecommendationLogic {
  // identifica los códigos de acuerdo a lluvia
  static bool isRainy(int code) {
    return [51, 53, 55, 56, 57, 61, 63, 65, 66, 67,
            80, 81, 82].contains(code);
  }

  // identificar los códigos de acuerdo a tormentas
  static bool isStorm(int code) {
    return [95, 96, 99].contains(code);
  }

  // para clasifica el clima según las reglas de negocio
  static String classifyWeather(Weather weather) {
    if (isRainy(weather.weatherCode) ||
        isStorm(weather.weatherCode)) {
      return 'Clima lluvioso';
    }

    if (weather.temperature < 15) {
      return 'Clima frío';
    } else if (weather.temperature < 25) {
      return 'Clima agradable';
    } else {
      return 'Clima caluroso';
    }
  }

  // seleccionar las actividades según la clasificación
  static List<String> getActivities(Weather weather) {
    switch (classifyWeather(weather)) {
      case 'Clima lluvioso':
        return ActivitiesData.rainy;

      case 'Clima frío':
        return ActivitiesData.cold;

      case 'Clima agradable':
        return ActivitiesData.pleasant;

      case 'Clima caluroso':
        return ActivitiesData.hot;

      default:
        return [];
    }
  }

  // generar los consejos preventivos
  static List<String> getTips(Weather weather) {
    List<String> tips = [];

    // Consejos para tormentas
    if (isStorm(weather.weatherCode)) {
      tips.addAll([
        'Permanecer en espacios cerrados y seguros',
        'Evitar actividades al aire libre',
        'Mantenerse alejado de ventanas',
        'Evitar refugiarse debajo de árboles',
        'Consultar las alertas meteorológicas oficiales',
      ]);
    }

    // Consejos para clima lluvioso
    else if (isRainy(weather.weatherCode)) {
      tips.addAll([
        'Llevar paraguas o impermeable si necesitas salir',
        'Utilizar calzado antideslizante',
        'Evitar caminar por zonas inundadas',
        'Tener precaución en superficies mojadas',
        'Utilizar ropa que proteja de la humedad',
      ]);
    }

    // Consejos para clima frío
    else if (weather.temperature < 15) {
      tips.addAll([
        'Utilizar ropa abrigada',
        'Consumir bebidas calientes',
        'Evitar la exposición prolongada al frío',
        'Proteger las manos y el cuello del frío',
        'Mantenerse en espacios con temperatura agradable',
      ]);
    }

    // Consejos para clima agradable
    else if (weather.temperature < 25) {
      tips.addAll([
        'Utilizar ropa cómoda',
        'Mantenerse hidratado durante el día',
        'Utilizar calzado adecuado para caminar',
        'Llevar una chaqueta ligera si vas a salir',
        'Realizar descansos durante las actividades físicas',
      ]);
    }

    // Consejos para clima caluroso
    else {
      tips.addAll([
        'Mantenerse hidratado y buscar lugares frescos',
        'Utilizar ropa ligera y transpirable',
        'Evitar actividades físicas intensas bajo el sol',
        'Permanecer en espacios ventilados',
        'Realizar descansos frecuentes en lugares frescos',
      ]);
    }

    if (weather.uvIndex >= 3) {
      tips.addAll([
        'Utilizar protector solar si existe exposición al sol',
        'Utilizar gafas de sol con protección UV',
        'Buscar sombra y evitar la exposición prolongada al sol',
      ]);
    }

    return tips;
  }

  // convertir el código meteorológico en descripción
  static String getWeatherDescription(int code) {
    switch (code) {
      case 0:
        return 'Despejado';

      case 1:
        return 'Mayormente despejado';

      case 2:
        return 'Parcialmente nublado';

      case 3:
        return 'Nublado';

      case 45:
      case 48:
        return 'Niebla';

      case 51:
      case 53:
      case 55:
      case 56:
      case 57:
        return 'Llovizna';

      case 61:
      case 63:
      case 65:
      case 66:
      case 67:
        return 'Lluvia';

      case 71:
      case 73:
      case 75:
      case 77:
      case 85:
      case 86:
        return 'Nieve';

      case 80:
      case 81:
      case 82:
        return 'Aguacero';

      case 95:
      case 96:
      case 99:
        return 'Tormenta';

      default:
        return 'Condición desconocida';
    }
  }
}
