import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ChartView extends StatefulWidget {
  final Map<String, dynamic> chartData;

  const ChartView({
    Key? key,
    required this.chartData,
  }) : super(key: key);

  @override
  _ChartViewState createState() => _ChartViewState();
}

class _ChartViewState extends State<ChartView> {
  String _selectedRange = '1 week';
  List<FlSpot> _data = [];

  @override
  void initState() {
    super.initState();
    _selectedRange = '1 week';
    _data = _convertChartData(_selectedRange);
  }

  // Convert chart data from API to FlSpot list
  List<FlSpot> _convertChartData(String range) {
    String key =
        range.replaceAll(' ', '_').toLowerCase(); // e.g., '1 day' -> '1_day'
    List<dynamic> rawData = widget.chartData[key] ?? [];
    return rawData
        .map<FlSpot>(
          (point) => FlSpot(
            point['x'].toDouble(),
            point['y'].toDouble(),
          ),
        )
        .toList();
  }

  // Handle range selection
  void _onRangeSelected(String range) {
    setState(() {
      _selectedRange = range;
      _data = _convertChartData(range);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Container(
          height: 200,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFFC5C8C6),
              style: BorderStyle.solid,
              width: 1,
            ),
          ),
          child: LineChart(
            LineChartData(
              lineBarsData: [
                LineChartBarData(
                  spots: _data,
                  isCurved: true,
                  color: Colors.blue,
                  barWidth: 3,
                  belowBarData: BarAreaData(show: false),
                  dotData: FlDotData(show: false),
                ),
              ],
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 22,
                    getTitlesWidget: (value, meta) => Text(
                      '${value.toInt()}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    getTitlesWidget: (value, meta) => Text(
                      value.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(show: false),
            ),
          ),
        ),
        TimeRangeTabs(
          selectedRange: _selectedRange,
          onRangeSelected: _onRangeSelected,
        ),
      ],
    );
  }
}

class TimeRangeTabs extends StatelessWidget {
  final String selectedRange;
  final ValueChanged<String> onRangeSelected;

  const TimeRangeTabs({
    Key? key,
    required this.selectedRange,
    required this.onRangeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> ranges = ['1 day', '1 week', '1 month', '1 year', 'All'];
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFFF5F5F5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: ranges
            .map((range) => _buildTab(range, selectedRange == range))
            .toList(),
      ),
    );
  }

  Widget _buildTab(String text, bool isSelected) {
    return GestureDetector(
      onTap: () => onRangeSelected(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected ? Colors.white : Colors.transparent,
        ),
        child: Text(
          text,
          style: TextStyle(
            color:
                isSelected ? const Color(0xFF313A34) : const Color(0xFF647067),
            fontSize: 14,
            fontWeight: FontWeight.w800,
            fontFamily: 'Nunito',
            letterSpacing: -0.08,
          ),
        ),
      ),
    );
  }
}
