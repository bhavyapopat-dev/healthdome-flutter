import 'package:flutter/material.dart';
import 'package:iwellhub/pages/ai_assistant/chat_topic_card.dart';

class ChatTopics extends StatelessWidget {
  const ChatTopics({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'My Chatbot Topics',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Chakra Petch',
                ),
              ),
              Text(
                'Add New',
                style: TextStyle(
                  color: Color(0xFF7C3AED),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Chakra Petch',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                ChatTopicCard(
                  title: 'Knee Hurts',
                  model: 'GPT-5',
                  total: '251',
                ),
                SizedBox(width: 12),
                ChatTopicCard(
                  title: 'Breathing Issue Can\'t Breathe',
                  model: 'GPT-5',
                  total: '251',
                ),
                SizedBox(width: 12),
                ChatTopicCard(
                  title: 'Breathing Issue Can\'t Breathe',
                  model: 'GPT-5',
                  total: '251',
                ),
                SizedBox(width: 12),
                ChatTopicCard(
                  title: 'Breathing Issue Can\'t Breathe',
                  model: 'GPT-5',
                  total: '251',
                ),
                SizedBox(width: 12),
                ChatTopicCard(
                  title: 'Breathing Issue Can\'t Breathe',
                  model: 'GPT-5',
                  total: '251',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
