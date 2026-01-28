import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MedicationStatistics extends StatelessWidget {
  final int totalTaken;
  final List<dynamic> taken;
  final List<dynamic> rescheduled;
  final List<dynamic> skipped;

  const MedicationStatistics({
    Key? key,
    required this.totalTaken,
    required this.taken,
    required this.rescheduled,
    required this.skipped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ensure lists have exactly 7 elements (one for each day of the week)
    assert(taken.length == 7);
    assert(rescheduled.length == 7);
    assert(skipped.length == 7);

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Statistics',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$totalTaken Taken',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    Row(
                      children: [
                        CustomImageView(
                          imagePath: 'assets/svg/med_detail head 3.svg',
                          width: 20,
                          height: 20,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Weekly',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_drop_down, color: Color(0xFF1F2937)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(
                        show: true,
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (double value, TitleMeta meta) {
                              switch (value.toInt()) {
                                case 0:
                                  return Text('Mon');
                                case 1:
                                  return Text('Tue');
                                case 2:
                                  return Text('Wed');
                                case 3:
                                  return Text('Thu');
                                case 4:
                                  return Text('Fri');
                                case 5:
                                  return Text('Sat');
                                case 6:
                                  return Text('Sun');
                                default:
                                  return Container();
                              }
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      barGroups:
                          _buildBarGroups(), // Generate bar groups dynamically
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLegendItem('Taken', Color(0xFF1E64FA)),
                    _buildLegendItem('Reschedule', Color(0xFFD1D5DB)),
                    _buildLegendItem('Skipped', Color(0xFFF43F5E)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<BarChartGroupData> _buildBarGroups() {
    List<BarChartGroupData> groups = [];
    // There should be 7 days. Build a BarChartGroupData for each day.
    for (int i = 0; i < 7; i++) {
      groups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: taken[i].toDouble(),
              color: Color(0xFF1E64FA), // Taken color
              width: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            BarChartRodData(
              toY: rescheduled[i].toDouble(),
              color: Color(0xFFD1D5DB), // Rescheduled color
              width: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            BarChartRodData(
              toY: skipped[i].toDouble(),
              color: Color(0xFFF43F5E), // Skipped color
              width: 8,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
          barsSpace: 4, // Space between bars
        ),
      );
    }
    return groups;
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
        SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
          ),
        ),
      ],
    );
  }
}
