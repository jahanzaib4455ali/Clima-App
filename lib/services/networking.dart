class WeatherModel {
  final String cityName;
  final String weatherMain;
  final double temperature;
  final int humidity;       // Added
  final double windSpeed;   // Added

  WeatherModel({
    required this.cityName,
    required this.weatherMain,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      weatherMain: json['weather'][0]['main'],
      temperature: (json['main']['temp'] as num).toDouble(),
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}
