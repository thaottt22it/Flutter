
// screens/weather_screen.dart: The main screen that displays the weather.
import 'package:flutter/material.dart';
import '../models/weather_data.dart';
import '../services/weather_service.dart';
import '../widgets/weather_card.dart';
import '../widgets/loading_indicator.dart';
import '../widgets/forecast_list.dart';
import '../theme/app_theme.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);

  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();
  Future<WeatherData>? _weatherDataFuture;
  bool _isSearching = false;
  String? _lastQuery;

  @override
  void initState() {
    super.initState();
    // Fetch weather for the current location initially
    _fetchWeather();
  }

  void _fetchWeather({String? city}) {
    setState(() {
      _lastQuery = city;
      if (city != null && city.isNotEmpty) {
        _weatherDataFuture = _weatherService.fetchWeatherByCity(city);
      } else {
        _weatherDataFuture = _weatherService.fetchWeatherByLocation();
      }
    });
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
      }
    });
  }

  void _onSearchSubmitted(String query) {
    if (query.isNotEmpty) {
      _fetchWeather(city: query);
      _toggleSearch(); // Hide search bar after searching
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.backgroundDecoration,
      child: Scaffold(
        appBar: AppBar(
          title: _isSearching
              ? TextField(
                  controller: _searchController,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Enter city name...',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                  ),
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  onSubmitted: _onSearchSubmitted,
                )
              : const Text('Weather App'),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(_isSearching ? Icons.close : Icons.search, color: Colors.white),
              onPressed: _toggleSearch,
            ),
            // Only show refresh button when not searching
            if (!_isSearching)
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: () => _fetchWeather(city: _lastQuery),
              ),
          ],
        ),
        body: FutureBuilder<WeatherData>(
          future: _weatherDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const LoadingIndicator();
            } else if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Error: ${snapshot.error}',
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => _fetchWeather(city: _lastQuery),
                        child: const Text('Try Again'),
                      )
                    ],
                  ),
                ),
              );
            } else if (snapshot.hasData) {
              final weatherData = snapshot.data!;
              return SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    WeatherCard(weather: weatherData.weather),
                    const SizedBox(height: 40),
                    const Text(
                      '5-Day Forecast',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ForecastList(forecast: weatherData.forecast),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            } else {
              return const Center(
                child: Text(
                  'Search for a city or refresh to get weather data.',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
