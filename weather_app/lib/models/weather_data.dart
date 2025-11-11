// models/weather_data.dart: Combines current weather and forecast data.
import './weather.dart';
import './forecast.dart';

class WeatherData {
  final Weather weather;
  final Forecast forecast;

  WeatherData({required this.weather, required this.forecast});
}
