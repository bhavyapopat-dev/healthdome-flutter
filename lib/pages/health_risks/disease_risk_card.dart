import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:iwellhub/pages/health_risks/custom_percent_indicator.dart'; // Import for your custom indicator

class DiseaseRiskCard extends StatelessWidget {
  final String iconUrl;
  final String title;
  final String subtitle;
  final int riskPercentage;

  const DiseaseRiskCard({
    Key? key,
    required this.iconUrl,
    required this.title,
    required this.subtitle,
    required this.riskPercentage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF090E1D).withOpacity(0.05),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: const Color(0xFFF1F5F9),
            ),
            child: Center(
              child: CustomImageView(
                imagePath: iconUrl,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: const Color(0xFF1E293B),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.06,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: const Color(0xFF475569),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.04,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Replace the static Container with your CustomCircularIndicator
          CustomCircularIndicator(
            percent: riskPercentage,
          ),
        ],
      ),
    );
  }
}
