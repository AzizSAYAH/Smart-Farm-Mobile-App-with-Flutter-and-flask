import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherPage extends StatefulWidget {
  const WeatherPage({Key? key}) : super(key: key);

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final String apiKey = '7b33dfb4b40e47728ab102301252504'; // Replace with your WeatherAPI key
  final String location = 'Tunis';
  List<dynamic> forecastDays = [];

  @override
  void initState() {
    super.initState();
    fetchWeatherData();
  }

  Future<void> fetchWeatherData() async {
    final url = Uri.parse(
        'https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$location&days=7');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        forecastDays = jsonData['forecast']['forecastday'];
      });
    } else {
      print('Failed to load weather data');
    }
  }

  IconData getWeatherIcon(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains('sun') || condition.contains('clear')) {
      return Icons.wb_sunny;
    } else if (condition.contains('rain')) {
      return Icons.beach_access;
    } else if (condition.contains('snow')) {
      return Icons.ac_unit;
    } else if (condition.contains('wind')) {
      return Icons.air;
    } else if (condition.contains('cloud')) {
      return Icons.cloud;
    }
    return Icons.help_outline;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Weather'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/your_background.jpg', // Your background image
              fit: BoxFit.cover,
            ),
          ),

          // Semi-transparent overlay for better text visibility
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),

          // Weather data content
          forecastDays.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
            itemCount: forecastDays.length,
            itemBuilder: (context, index) {
              final day = forecastDays[index];
              final date = day['date'];
              final condition = day['day']['condition']['text'];
              final icon = getWeatherIcon(condition);
              final maxTemp = day['day']['maxtemp_c'];
              final minTemp = day['day']['mintemp_c'];

              return Card(
                margin: const EdgeInsets.all(10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: Icon(icon, size: 40, color: Colors.blueAccent),
                  title: Text(date),
                  subtitle: Text(
                    '$condition\nHigh: $maxTemp°C / Low: $minTemp°C',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
