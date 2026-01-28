import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class VitalCard extends StatelessWidget {
  final String type;
  final String title;
  final double progress;
  final String status;
  final String imageUrl;

  const VitalCard({
    required this.type,
    required this.title,
    required this.progress,
    required this.status,
    required this.imageUrl,
  });

  Color _getStatusColor(double progress) {
    if (progress < 0.25) {
      return const Color(0xFFF43F5E);
    } else if (progress >= 0.25 && progress < 0.5) {
      return const Color(0xFFFACC15);
    } else {
      return const Color(0xFF84CC16);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color statusColor = _getStatusColor(progress);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: Colors.white,
      ),
      child: Row(
        children: [
          CustomImageView(imagePath: imageUrl, width: 106, height: 106),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: const Color(0xFF647067),
                        ),
                      ),
                      child: Text(
                        type,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF647067),
                          letterSpacing: -0.05,
                          fontFamily: 'Nunito',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.13,
                    color: const Color(0xFF313A34),
                    fontFamily: 'Nunito',
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: const Color(0xFFF5F5F5),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: statusColor, // Color is determined here
                      ),
                    ),
                  ),
                ),
                if (status.isNotEmpty) const SizedBox(height: 12),
                if (status.isNotEmpty)
                  Text(
                    status,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.08,
                      color: const Color(0xFF647067),
                      fontFamily: 'Nunito',
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
