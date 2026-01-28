import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ProUpgradeCard extends StatelessWidget {
  const ProUpgradeCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEDE9FE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Go Pro, Now!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Chakra Petch',
                  ),
                ),
                const SizedBox(height: 12),
                _buildFeatureRow(
                    'assets/svg/purple_chat.svg', 'Unlimited Chat'),
                const SizedBox(height: 6),
                _buildFeatureRow(
                    'assets/svg/purple_fast_response.svg', 'Fast Response'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7C3AED),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Go Pro, Now!',
                        style: TextStyle(color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.star, color: Colors.white)
                    ],
                  ),
                ),
              ],
            ),
          ),
          CustomImageView(
            imagePath: 'assets/svg/Chatbot_Artificial_Intelligence_2_.svg',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(String iconUrl, String text) {
    return Row(
      children: [
        CustomImageView(
          imagePath: iconUrl,
          width: 16,
          height: 16,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            fontFamily: 'Chakra Petch',
          ),
        ),
      ],
    );
  }
}
