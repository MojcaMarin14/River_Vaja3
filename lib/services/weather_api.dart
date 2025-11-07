import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather_models.dart';

class WeatherApi {
  WeatherApi()
      : _dio = Dio(BaseOptions(
    baseUrl: 'https://api.openweathermap.org/data/2.5',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 20),
  )) {
    _dio.interceptors.add(LogInterceptor(
      requestBody: false, responseBody: false,
      requestHeader: false, responseHeader: false,
    ));
  }

  final Dio _dio;

  String get _key {
    final k = dotenv.env['OPENWEATHER_API_KEY'] ?? '';
    if (k.isEmpty) {
      throw Exception('Missing OPENWEATHER_API_KEY in .env');
    }
    return k;
  }

  Future<CurrentWeather> currentByCity(String city,
      {String units = 'metric', String lang = 'en'}) async {
    final res = await _dio.get('/weather', queryParameters: {
      'q': city,
      'appid': _key,
      'units': units,
      'lang': lang,
    });
    return CurrentWeather.fromJson(res.data);
  }

  /// 5-dnevna napoved v 3-urnih intervalih
  Future<List<ForecastEntry>> forecastByCity(String city,
      {String units = 'metric', String lang = 'en'}) async {
    final res = await _dio.get('/forecast', queryParameters: {
      'q': city,
      'appid': _key,
      'units': units,
      'lang': lang,
    });
    final list = (res.data['list'] as List)
        .map((e) => ForecastEntry.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }
}
