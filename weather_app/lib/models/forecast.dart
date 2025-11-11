// models/forecast.dart: Defines the Forecast data model.

class Forecast {
  final List<DailyForecast> daily;

  Forecast({required this.daily});

  factory Forecast.fromJson(Map<String, dynamic> json) {
    List<DailyForecast> dailyForecasts = [];
    if (json['list'] != null) {
      // The API returns forecasts in 3-hour intervals. We'll group them by day.
      Map<int, List<dynamic>> forecastsByDay = {};
      for (var item in json['list']) {
        DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000);
        int day = dateTime.day;
        if (forecastsByDay[day] == null) {
          forecastsByDay[day] = [];
        }
        forecastsByDay[day]!.add(item);
      }

      // For each day, find the min/max temp and the most common weather condition.
      forecastsByDay.forEach((day, items) {
        dailyForecasts.add(DailyForecast.fromHourly(items));
      });
    }
    // Take the next 5 days
    return Forecast(daily: dailyForecasts.take(5).toList());
  }
}

class DailyForecast {
  final DateTime date;
  final double minTemp;
  final double maxTemp;
  final String condition;
  final String iconCode;

  DailyForecast({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.condition,
    required this.iconCode,
  });

  factory DailyForecast.fromHourly(List<dynamic> hourlyData) {
    double minTemp = double.maxFinite;
    double maxTemp = double.minPositive;
    Map<String, int> conditionCounts = {};

    for (var item in hourlyData) {
      minTemp = (item['main']['temp_min'] < minTemp) ? item['main']['temp_min'].toDouble() : minTemp;
      maxTemp = (item['main']['temp_max'] > maxTemp) ? item['main']['temp_max'].toDouble() : maxTemp;
      String condition = item['weather'][0]['main'];
      conditionCounts[condition] = (conditionCounts[condition] ?? 0) + 1;
    }

    String dominantCondition = conditionCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
    
    // Use the icon from the noon forecast for simplicity
    var noonForecast = hourlyData.firstWhere((item) => DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000).hour >= 12, orElse: () => hourlyData.first);


    return DailyForecast(
      date: DateTime.fromMillisecondsSinceEpoch(hourlyData.first['dt'] * 1000),
      minTemp: minTemp,
      maxTemp: maxTemp,
      condition: dominantCondition,
      iconCode: noonForecast['weather'][0]['icon'],
    );
  }

  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode@2x.png';
}
