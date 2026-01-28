import 'package:flutter/material.dart';
import 'package:iwellhub/pages/dashboard_2/conversation_stats.dart';
import 'package:iwellhub/pages/dashboard_2/go_pro_button.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class HealthChatbotWidget extends StatelessWidget {
  final String total;
  final String left;
  const HealthChatbotWidget({Key? key, required this.total, required this.left})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Turing AI Health Chatbot',
            style: TextStyle(
              fontFamily: 'Chakra Petch',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
              letterSpacing: -0.06,
            ),
          ),
          SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color(0xFF1E64FA),
              border: Border.all(color: Colors.white),
            ),
            padding: EdgeInsets.only(left: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ConversationStats(total: total, left: left),
                      SizedBox(height: 12),
                      GoProButton(),
                    ],
                  ),
                ),
                CustomImageView(
                  imagePath: 'assets/svg/chatbot_bg.svg',
                  width: 160,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
