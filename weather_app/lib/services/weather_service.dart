
// services/weather_service.dart: Fetches weather data from the OpenWeatherMap API.
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';
import '../models/forecast.dart';
import '../models/weather_data.dart';
import 'location_service.dart';

class WeatherService {
  static const String _apiKey = 'f34e2243a3f0a4467603a343a6c2e1d9'; // Replace with your OpenWeatherMap API key
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  final LocationService _locationService = LocationService();

  Future<WeatherData> fetchWeatherByLocation() async {
    try {
      final position = await _locationService.getCurrentPosition();
      final lat = position.latitude;
      final lon = position.longitude;
      
      return _fetchWeatherData('$_baseUrl/weather?lat=$lat&lon=$lon', '$_baseUrl/forecast?lat=$lat&lon=$lon');
    } catch (e) {
      throw Exception('Failed to fetch weather by location: $e');
    }
  }

  Future<WeatherData> fetchWeatherByCity(String city) async {
    try {
      return _fetchWeatherData('$_baseUrl/weather?q=$city', '$_baseUrl/forecast?q=$city');
    } catch (e) {
      throw Exception('Failed to fetch weather for city $city: $e');
    }
  }

  Future<WeatherData> _fetchWeatherData(String weatherUrl, String forecastUrl) async {
    final weatherResponseFuture = http.get(Uri.parse('$weatherUrl&appid=$_apiKey&units=metric'));
    final forecastResponseFuture = http.get(Uri.parse('$forecastUrl&appid=$_apiKey&units=metric'));

    final responses = await Future.wait([weatherResponseFuture, forecastResponseFuture]);

    final weatherResponse = responses[0];
    final forecastResponse = responses[1];

    if (weatherResponse.statusCode == 200 && forecastResponse.statusCode == 200) {
      final weatherJson = jsonDecode(weatherResponse.body);
      final forecastJson = jsonDecode(forecastResponse.body);
      
      return WeatherData(
        weather: Weather.fromJson(weatherJson),
        forecast: Forecast.fromJson(forecastJson),
      );
    } else {
      // Find the first failed response to show a more specific error
      if (weatherResponse.statusCode != 200) {
        throw Exception('Failed to load current weather: ${weatherResponse.reasonPhrase}');
      }
      throw Exception('Failed to load forecast data: ${forecastResponse.reasonPhrase}');
    }
  }
}
