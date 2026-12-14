import 'package:geolocator/geolocator.dart';
import 'dart:async';

class LocationService {
  Future<Position> getLocation() async {
    // Verificar si la ubicación está activada
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('Activa la ubicación del dispositivo.');
    }

    // Verificar los permisos de ubicación
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw Exception('Permiso de ubicación denegado.');
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Habilita el permiso de ubicación desde los ajustes.');
    }
    
    // Obtiene las coordenadas actuales
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 20),
        ),
      );
    } on TimeoutException {
      throw Exception('No se pudo obtener la ubicación. Intenta nuevamente.');
    }
  }
}
