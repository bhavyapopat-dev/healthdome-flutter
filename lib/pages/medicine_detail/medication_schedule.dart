import 'package:flutter/material.dart';

class MedicationSchedule extends StatelessWidget {
  final List<dynamic> days;
  final List<dynamic> scheduleItems;

  const MedicationSchedule({
    Key? key,
    required this.days,
    required this.scheduleItems,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Map full day names to abbreviations (first letter)
    String _getDayAbbreviation(String day) {
      return day.isNotEmpty ? day[0] : '';
    }

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Weekly Stats Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Weekly Stats',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E64FA),
                ),
              ),
            ],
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
                    // Dynamically generate day status widgets
                    for (var dayData in days)
                      _buildDayStatus(
                        _getDayAbbreviation(dayData['day'] ?? ''),
                        dayData['status']?.toLowerCase() ?? '',
                      ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLegendItem('Taken', Color(0xFF1E64FA)),
                    _buildLegendItem('Reschedule', Color(0xFF9CA3AF)),
                    _buildLegendItem('Skipped', Color(0xFFF43F5E)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          // Active Schedule Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Active Schedule',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E64FA),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          // Dynamically generate schedule items from scheduleItems list
          for (var item in scheduleItems) ...[
            _buildScheduleItem(
              item['time'] ?? '',
              item['condition'] ?? '',
              item['dosage'] ?? '',
              item['status'] ?? false,
            ),
            SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _buildDayStatus(String dayAbbreviation, String status) {
    Color bgColor;
    Color textColor;
    IconData? icon;

    switch (status) {
      case 'taken':
        bgColor = Color(0xFF1E64FA);
        textColor = Color(0xFF4B5563);
        icon = Icons.check;
        break;
      case 'skipped':
        bgColor = Color(0xFFF43F5E);
        textColor = Color(0xFF4B5563);
        icon = Icons.close;
        break;
      case 'rescheduled':
        bgColor = Color(0xFF9CA3AF);
        textColor = Color(0xFF4B5563);
        icon = Icons.question_mark;
        break;
      default:
        bgColor = Colors.transparent;
        textColor = Color(0xFF4B5563);
        icon = null;
    }

    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: bgColor,
          ),
          child:
              icon != null ? Icon(icon, color: Colors.white, size: 20) : null,
        ),
        SizedBox(height: 4),
        Text(
          dayAbbreviation,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF4B5563),
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleItem(
      String time, String instruction, String dose, bool isActive) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isActive ? Color(0xFF1E64FA) : Color(0xFFE5E7EB),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.access_time,
              color: isActive ? Colors.white : Color(0xFF9CA3AF),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '$instruction • $dose',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isActive,
            onChanged: (value) {},
            activeColor: Color(0xFF1E64FA),
          ),
        ],
      ),
    );
  }
}
