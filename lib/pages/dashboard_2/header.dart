import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class Dashboard2Header extends StatelessWidget {
  final String userName;
  final DateTime date;
  final double healthPercentage;
  final bool isPro;
  final Function(MenuItem) setCurrentItem;

  const Dashboard2Header({
    Key? key,
    required this.userName,
    required this.date,
    required this.healthPercentage,
    required this.isPro,
    required this.setCurrentItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      color: const Color(0xFFF3F4F6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CustomImageView(
                      imagePath: 'assets/svg/d2 calendar.svg',
                      width: 16,
                      height: 16),
                  const SizedBox(width: 6),
                  Text(
                    DateFormat('MMM dd, yyyy').format(date),
                    style: const TextStyle(
                      fontFamily: 'Chakra Petch',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4B5563),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              Row(children: [
                GestureDetector(
                  onTap: () {
                    setCurrentItem(MenuItems.scanningScreen);
                  },
                  child: Container(
                    width: 26,
                    height: 26,
                    color: Colors.transparent,
                    child: CustomImageView(
                      imagePath: 'assets/svg/camera.svg',
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Container(
                  width: 26,
                  height: 26,
                  color: Colors.transparent,
                  child: CustomImageView(
                    imagePath: 'assets/svg/d2 notification.svg',
                  ),
                ),
              ]),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              setCurrentItem(MenuItems.scoreDetail);
            },
            child: Row(
              children: [
                UserAvatar(userName: userName),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, $userName! 👋',
                        style: const TextStyle(
                          fontFamily: 'Chakra Petch',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                          letterSpacing: -0.24,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          HealthStatus(percentage: healthPercentage),
                          const SizedBox(width: 8),
                          if (isPro)
                            Container(
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                color: Color(0xFFD1D5DB),
                                shape: BoxShape.circle,
                              ),
                            ),
                          const SizedBox(width: 8),
                          if (isPro) const ProBadge(),
                        ],
                      ),
                    ],
                  ),
                ),
                CustomImageView(
                    imagePath: 'assets/svg/right_chevron.svg',
                    width: 24,
                    height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProBadge extends StatelessWidget {
  const ProBadge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomImageView(
            imagePath: 'assets/svg/d2 star.svg', width: 16, height: 16),
        const SizedBox(width: 4),
        const Text(
          'Pro',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
            letterSpacing: -0.03,
          ),
        ),
      ],
    );
  }
}

class HealthStatus extends StatelessWidget {
  final double percentage;

  const HealthStatus({Key? key, required this.percentage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomImageView(
            imagePath: 'assets/svg/d2 health.svg', width: 16, height: 16),
        const SizedBox(width: 4),
        Text(
          '${percentage.toStringAsFixed(0)}% Healthy',
          style: const TextStyle(
            fontFamily: 'Chakra Petch',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
            letterSpacing: -0.03,
          ),
        ),
      ],
    );
  }
}

class UserAvatar extends StatelessWidget {
  final String userName;

  const UserAvatar({Key? key, required this.userName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomImageView(
      imagePath: 'assets/images/default_avatar.png',
      width: 64,
      height: 64,
      fit: BoxFit.cover,
    );
  }
}
