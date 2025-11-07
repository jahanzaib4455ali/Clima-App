// lib/screens/location_screen.dart
import 'package:flutter/material.dart';

class LocationScreen extends StatelessWidget {
  final Map<String, dynamic> weatherData;

  LocationScreen({required this.weatherData});

  @override
  Widget build(BuildContext context) {
    double temperature = weatherData['main']['temp'];
    String cityName = weatherData['name'];
    String weatherMain = weatherData['weather'][0]['main'];
    int humidity = weatherData['main']['humidity'];
    double windSpeed = weatherData['wind']['speed'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Weather in $cityName'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${temperature.toStringAsFixed(1)} °C',
              style: TextStyle(fontSize: 48),
            ),
            SizedBox(height: 16),
            Text(
              weatherMain,
              style: TextStyle(fontSize: 32),
            ),
            SizedBox(height: 16),
            Text(
              'Humidity: $humidity%',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 8),
            Text(
              'Wind Speed: ${windSpeed.toStringAsFixed(1)} m/s',
              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
