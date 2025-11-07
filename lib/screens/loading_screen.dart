// lib/screens/loading_screen.dart
import 'package:flutter/material.dart';
import '../services/location.dart';

import '../services/weather.dart';
import 'location_screen.dart';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  LocationService locationService = LocationService();
  WeatherService weatherService = WeatherService();

  @override
  void initState() {
    super.initState();
    getLocationAndWeather();
  }

  void getLocationAndWeather() async {
    final position = await locationService.getCurrentLocation();
    if (position != null) {
      final weatherData =
      await weatherService.fetchWeather(position.latitude, position.longitude);
      if (weatherData != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LocationScreen(weatherData: weatherData),
          ),
        );
      } else {
        print('Weather data is null');
      }
    } else {
      print('Position is null');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
