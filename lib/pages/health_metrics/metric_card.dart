import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final String chartImage;
  final Color iconColor; // New parameter for icon color

  const MetricCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    required this.chartImage,
    this.iconColor = const Color(0xFF1E293B), // Default color if not provided
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: const Color(0xFFF1F5F9),
            ),
            child: Icon(icon,
                size: 24, color: iconColor), // Use the passed iconColor
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: const Color(0xFF1E293B),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.04,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      value,
                      style: TextStyle(
                        color: const Color(0xFF1E293B),
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.24,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      unit,
                      style: TextStyle(
                        color: const Color(0xFF475569),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.04,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          CustomImageView(
            imagePath: chartImage,
            width: 80,
            height: 56,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
