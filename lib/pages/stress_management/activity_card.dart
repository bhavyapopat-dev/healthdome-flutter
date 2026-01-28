import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ActivityCard extends StatelessWidget {
  final String icon;
  final int score;
  final String title;
  final String duration;
  final int stressReduction;

  const ActivityCard({
    Key? key,
    required this.icon,
    required this.score,
    required this.title,
    required this.duration,
    required this.stressReduction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 8),
            blurRadius: 16,
            color: const Color(0xFF3F3C36).withOpacity(0.05),
          ),
        ],
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: icon,
            width: 40,
            height: 40,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFC9C7C5),
                    ),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Text(
                    '+$score iWellHub Score',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.02,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: TextStyle(
                    color: primaryAppColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.05,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    CustomImageView(
                      imagePath: 'assets/svg/stress_clock.svg',
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      duration,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.03,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFC9C7C5),
                        borderRadius: BorderRadius.circular(1234),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CustomImageView(
                      imagePath: 'assets/svg/stress_emoji.svg',
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '-$stressReduction stress',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.03,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 242, 246, 247),
              borderRadius: BorderRadius.circular(100),
            ),
            child: CustomImageView(
              imagePath: 'assets/svg/Solid arrow right.svg',
              width: 32,
              height: 32,
            ),
          ),
        ],
      ),
    );
  }
}
