import 'package:flutter/material.dart';
import 'package:iwellhub/pages/ai_assistant/top_nav.dart';
import 'package:iwellhub/pages/ai_assistant/conversation_stats.dart';
import 'package:iwellhub/pages/ai_assistant/chat_topics.dart';
import 'package:iwellhub/pages/ai_assistant/pro_upgrade_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class WellnessAssistantScreen extends StatelessWidget {
  const WellnessAssistantScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
            child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          Container(
            color: const Color(0xFF1F2937),
            child: Stack(
              children: [
                CustomImageView(
                  imagePath: 'assets/svg/wellness_assistant_bg.svg',
                  fit: BoxFit.contain,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: const [
                      TopNav(),
                      SizedBox(height: 32),
                      ConversationStats(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -44),
            child: CustomImageView(
              imagePath: 'assets/svg/black_add FAB.svg',
              width: 100,
              height: 100,
            ),
          ),
          const ChatTopics(),
          const ProUpgradeCard(),
          const SizedBox(height: 54),
        ],
      ),
    )));
  }
}
