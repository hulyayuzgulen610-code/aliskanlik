import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../providers/stats_provider.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatsProvider>();
    final data = stats.habitsByTitle();

    return Scaffold(
      appBar: AppBar(title: const Text("İstatistikler 📊")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _statCard(
              title: "Tamamlanan alışkanlık",
              value: stats.totalCompleted.toString(),
              icon: Icons.check_circle,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: data.isEmpty
                  ? const Center(
                      child: Text(
                        "Henüz veri yok 😴\nHadi bir alışkanlık yap!",
                        textAlign: TextAlign.center,
                      ),
                    )
                  : BarChart(
                      BarChartData(
                        borderData: FlBorderData(show: false),
                        gridData: FlGridData(show: false),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                final title = data.keys.elementAt(
                                  value.toInt() % data.length,
                                );
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    title,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: List.generate(data.length, (index) {
                          final count = data.values.elementAt(index).toDouble();
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: count,
                                width: 18,
                                borderRadius: BorderRadius.circular(6),
                                color: Colors.deepPurple,
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.deepPurple.withOpacity(0.1),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.deepPurple),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(value, style: const TextStyle(fontSize: 20)),
            ],
          ),
        ],
      ),
    );
  }
}
