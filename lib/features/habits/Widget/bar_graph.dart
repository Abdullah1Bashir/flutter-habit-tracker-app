import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarGraph extends StatelessWidget {
  final List<double> weeklySummary;
  final String unit;

  const BarGraph({super.key, required this.weeklySummary, required this.unit});

  @override
  Widget build(BuildContext context) {
    double maxY =
    (weeklySummary.reduce((a, b) => a > b ? a : b)).ceilToDouble();
    maxY = maxY < 6 ? 6 : maxY;

    return BarChart(
      BarChartData(
        maxY: maxY,
        minY: 0,
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (val, meta) => Text(
                "${val.toInt()}$unit",
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (val, meta) {
                const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                return Text(
                  days[val.toInt() % 7],
                  style: TextStyle(color: Colors.white),
                );
              },
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        barGroups: List.generate(
          weeklySummary.length,
              (index) => BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: weeklySummary[index],
                color: weeklySummary[index] >= 3
                    ? const Color(0xFF2BEE79)
                    : const Color(0x4D2BEE79),
                width: 35,
                borderRadius: BorderRadius.circular(4),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: maxY,
                  color: Colors.white10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}