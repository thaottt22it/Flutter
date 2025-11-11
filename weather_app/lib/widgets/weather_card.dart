
// widgets/weather_card.dart: Displays weather information in a card.
import 'package:flutter/material.dart';
import '../models/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;

  const WeatherCard({Key? key, required this.weather}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(weather.iconUrl, scale: 0.7),
          Text(
            '${weather.temperature.round()}°C',
            style: textTheme.displayLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            weather.condition,
            style: textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            weather.cityName,
            style: textTheme.titleLarge?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
