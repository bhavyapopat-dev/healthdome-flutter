import 'package:flutter/material.dart';

class PillInfoCard extends StatelessWidget {
  final String name;
  final String description;

  const PillInfoCard({
    Key? key,
    required this.name,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          name,
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 36,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.47,
          ),
        ),
        SizedBox(height: 12),
        Text(
          description,
          style: TextStyle(
            color: Color(0xFF4B5563),
            fontSize: 16,
            fontWeight: FontWeight.normal,
            letterSpacing: -0.06,
          ),
        ),
      ],
    );
  }
}
