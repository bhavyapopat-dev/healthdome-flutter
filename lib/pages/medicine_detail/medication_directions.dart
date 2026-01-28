import 'package:flutter/material.dart';
import 'package:timelines/timelines.dart';

class MedicationDirections extends StatelessWidget {
  final List<dynamic> directions;

  const MedicationDirections({
    Key? key,
    required this.directions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Direction for Use',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Trust only iWellHealth, your trusted solution for effective health management. These specially formulated pain relief tablets are designed to provide targeted relief, ensuring you can regain control and comfort in your daily life.',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF4B5563),
            ),
          ),
          const SizedBox(height: 24),
          FixedTimeline(
            theme: TimelineThemeData(
              nodePosition: 0,
              color: Colors.blue,
              connectorTheme: ConnectorThemeData(
                thickness: 2.5,
                color: Colors.blue,
              ),
            ),
            children: List.generate(directions.length, (index) {
              final direction = directions[index];
              return _buildTimelineTile(
                title: direction['title'] ?? '',
                description: direction['description'] ?? '',
                isChecked: direction['checked'] ?? false,
                isLast: index == directions.length - 1,
              );
            }),
          ),
        ],
      ),
    );
  }

  TimelineTile _buildTimelineTile({
    required String title,
    required String description,
    required bool isChecked,
    required bool isLast,
  }) {
    return TimelineTile(
      nodeAlign: TimelineNodeAlign.start,
      contents: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF4B5563),
              ),
            ),
          ],
        ),
      ),
      node: TimelineNode(
        indicator: _buildSquareIndicator(isChecked),
        indicatorPosition: 0,
        endConnector: isLast
            ? null
            : SolidLineConnector(
                color: Colors.blue,
              ),
      ),
    );
  }

  Widget _buildSquareIndicator(bool isChecked) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: isChecked ? Color(0xFF1E64FA) : Colors.white,
        border: Border.all(
          color: isChecked ? Color(0xFF1E64FA) : Color(0xFFD1D5DB),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: isChecked
          ? Icon(
              Icons.check,
              color: Colors.white,
              size: 16,
            )
          : null,
    );
  }
}
