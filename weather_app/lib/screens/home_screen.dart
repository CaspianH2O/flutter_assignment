import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/weather_service.dart';
import '../services/firestore_service.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  final User user;

  HomeScreen({required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final FirestoreService _firestoreService = FirestoreService();
  final TextEditingController _controller = TextEditingController();
  Map<String, dynamic>? _weather;

  void _getWeather(String city) async {
    try {
      final data = await _weatherService.fetchWeather(city);
      setState(() => _weather = data);

      // Save to Firestore
      await _firestoreService.saveWeatherData(data);
    } catch (e) {
      print('Error fetching weather: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, ${widget.user.displayName}'),
        actions: [
          IconButton(
            icon: Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HistoryScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter city',
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () => _getWeather(_controller.text),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _weather != null
                ? Column(
                    children: [
                      Text('City: ${_weather!['name']}'),
                      Text('Temperature: ${_weather!['main']['temp']} °C'),
                      Text('Condition: ${_weather!['weather'][0]['description']}'),
                    ],
                  )
                : Text('Search for a city'),
          ],
        ),
      ),
    );
  }
}
