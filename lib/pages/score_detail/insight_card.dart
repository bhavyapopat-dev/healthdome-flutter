import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class InsightCard extends StatelessWidget {
  final String icon;
  final String value;
  final String title;
  final int changePercentage;
  final bool isPositive;
  final String? changeText;

  const InsightCard({
    Key? key,
    required this.icon,
    required this.value,
    required this.title,
    required this.changePercentage,
    required this.isPositive,
    this.changeText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomImageView(
                imagePath: icon,
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 4),
              Text(
                value,
                style: TextStyle(
                  color: const Color(0xFF313A34),
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.45,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: const Color(0xFF647067),
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.13,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    CustomImageView(
                      imagePath: isPositive
                          ? 'assets/svg/trend up.svg'
                          : 'assets/svg/trend down.svg',
                      width: 16,
                      height: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      changeText ?? '$changePercentage%',
                      style: TextStyle(
                        color: isPositive
                            ? const Color(0xFF3E6212)
                            : const Color(0xFFBE1229),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.05,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'vs last month',
                style: TextStyle(
                  color: const Color(0xFF313A34),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.05,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
