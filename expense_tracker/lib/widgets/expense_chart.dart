import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/expense.dart';

class ExpenseChart extends StatelessWidget {
  final List<Expense> expenses;

  const ExpenseChart({Key? key, required this.expenses}) : super(key: key);

  // Helper to group expenses by day of the week
  List<Map<String, dynamic>> get groupedExpenses {
    // Create a list for each day of the week
    List<Map<String, dynamic>> data = List.generate(7, (index) {
      final weekDay = DateTime.now().subtract(Duration(days: index));
      double totalSum = 0.0;

      for (var expense in expenses) {
        if (expense.date.year == weekDay.year &&
            expense.date.month == weekDay.month &&
            expense.date.day == weekDay.day) {
          totalSum += expense.amount;
        }
      }

      return {
        'day': DateFormat.E().format(weekDay).substring(0, 1), // e.g., 'M', 'T'
        'amount': totalSum,
        'dayIndex': 6 - index, // To order the days correctly
      };
    }).reversed.toList();

    return data;
  }

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const SizedBox.shrink(); // Don't show the chart if there are no expenses
    }

    return AspectRatio(
      aspectRatio: 1.7,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              barGroups: groupedExpenses.map((data) {
                return BarChartGroupData(
                  x: data['dayIndex'],
                  barRods: [
                    BarChartRodData(
                      toY: data['amount'],
                      color: Colors.amber,
                      width: 16,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                );
              }).toList(),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      // value is the 'x' from BarChartGroupData
                      String text = '';
                      final dayData = groupedExpenses
                          .firstWhere((element) => element['dayIndex'] == value);
                      text = dayData['day'];
                      return SideTitleWidget(
                        axisSide: meta.axisSide,
                        child: Text(text),
                      );
                    },
                    reservedSize: 28,
                  ),
                ),
              ),
              borderData: FlBorderData(
                show: false,
              ),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: _calculateHorizontalInterval(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  double _calculateHorizontalInterval() {
    if (groupedExpenses.isEmpty) return 1;
    final maxAmount = groupedExpenses
        .map<double>((e) => e['amount'])
        .reduce((a, b) => a > b ? a : b);
    if (maxAmount < 10) return 1;
    if (maxAmount < 50) return 5;
    if (maxAmount < 100) return 10;
    return (maxAmount / 5).ceilToDouble();
  }
}
