import 'package:flutter/material.dart';
import 'models/weather.dart';
import 'services/location_service.dart';
import 'services/weather_service.dart';
import 'screens/home_screen.dart';
import 'screens/activities_screen.dart';
import 'screens/tips_screen.dart';

void main() {
  runApp(const ClimoodApp());
}

class ClimoodApp extends StatelessWidget {
  const ClimoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Climood',
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final LocationService locationService = LocationService();
  final WeatherService weatherService = WeatherService();

  Weather? weather;
  bool isLoading = true;
  String? error;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  // obtener la ubicación y consultar el clima
  Future<void> loadWeather() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final position = await locationService.getLocation();

      final result = await weatherService.getWeather(
        // latitud 
        position.latitude,
        // longitud
        position.longitude,
      );

      if (!mounted) return;

      setState(() {
        weather = result;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

// tener la pantalla seleccionada
Widget getSelectedScreen() {
  final screens = [
    HomeScreen(
      weather: weather!,
      onRefresh: loadWeather,
    ),
    ActivitiesScreen(weather: weather!),
    TipsScreen(weather: weather!),
  ];

  return screens[selectedIndex];
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Climood'),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          error!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: loadWeather,
                          child: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  ),
                )
              : getSelectedScreen(),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: selectedIndex,
                onTap: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Inicio',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.directions_walk),
                    label: 'Actividades',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.lightbulb_outline),
                    label: 'Consejos',
                  ),
              ],
        ),
    );
  }
}