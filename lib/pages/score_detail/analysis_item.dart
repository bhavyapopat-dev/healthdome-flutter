import 'package:flutter/material.dart';

class AnalysisItem extends StatelessWidget {
  final Color color;
  final String title;
  final int score;

  const AnalysisItem({
    Key? key,
    required this.color,
    required this.title,
    required this.score,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              border: Border.all(color: color, width: 4),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: const Color(0xFF313A34),
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.13,
              ),
            ),
          ),
          Text(
            '$score / 100',
            style: TextStyle(
              color: const Color(0xFFA2A9A4),
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.13,
            ),
          ),
        ],
      ),
    );
  }
}
