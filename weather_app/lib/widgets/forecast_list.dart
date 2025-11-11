// widgets/forecast_list.dart: Displays a list of daily forecasts.
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/forecast.dart';

class ForecastList extends StatelessWidget {
  final Forecast forecast;

  const ForecastList({Key? key, required this.forecast}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: forecast.daily.length,
      itemBuilder: (context, index) {
        final day = forecast.daily[index];
        return Card(
          color: Colors.white.withOpacity(0.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            leading: Image.network(day.iconUrl, width: 50, height: 50),
            title: Text(
              DateFormat('EEEE').format(day.date), // e.g., Tuesday
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              day.condition,
              style: const TextStyle(color: Colors.white70),
            ),
            trailing: Text(
              '${day.maxTemp.round()}° / ${day.minTemp.round()}°',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        );
      },
    );
  }
}
