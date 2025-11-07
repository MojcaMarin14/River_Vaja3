import 'package:intl/intl.dart';

class CurrentWeather {
  final String city;
  final double temp;
  final String description;
  final String icon;

  CurrentWeather({
    required this.city,
    required this.temp,
    required this.description,
    required this.icon,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      city: json['name'] ?? '',
      temp: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '',
    );
  }

  /// OpenWeatherMap ikona (slika)
  String get iconUrl => 'https://openweathermap.org/img/wn/$icon@2x.png';
}

class ForecastEntry {
  final DateTime date;
  final double temp;
  final String description;
  final String icon;

  ForecastEntry({
    required this.date,
    required this.temp,
    required this.description,
    required this.icon,
  });

  factory ForecastEntry.fromJson(Map<String, dynamic> json) {
    return ForecastEntry(
      date: DateTime.parse(json['dt_txt']),
      temp: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '',
    );
  }

  /// Izračunane vrednosti za prikaz
  String get iconUrl => 'https://openweathermap.org/img/wn/$icon.png';
  String get dayLabel => DateFormat('EEE').format(date); // npr. Mon, Tue
  String get hourLabel => DateFormat('HH:mm').format(date);
}
