import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ConversationStats extends StatelessWidget {
  const ConversationStats({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: 'assets/svg/chat_icon_white.svg',
              width: 64,
              height: 64,
            ),
            const Text(
              '215',
              style: TextStyle(
                color: Colors.white,
                fontSize: 72,
                fontWeight: FontWeight.bold,
                fontFamily: 'Chakra Petch',
              ),
            ),
          ],
        ),
        const Text(
          'Total Conversations',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
            fontFamily: 'Chakra Petch',
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildTag('GPT-6', 'assets/svg/ai_model_icon.svg'),
            const SizedBox(width: 8),
            _buildTag('1.2M LLMs', 'assets/svg/llm_icon.svg'),
          ],
        ),
      ],
    );
  }

  Widget _buildTag(String text, String iconUrl) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          CustomImageView(
            imagePath: iconUrl,
            width: 16,
            height: 16,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              fontFamily: 'Chakra Petch',
            ),
          ),
        ],
      ),
    );
  }
}
